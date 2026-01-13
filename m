From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prefetch-npm-deps: allow multiple lockfiles cached to a single cache
Date: Tue, 13 Jan 2026 14:03:40 +0000
Message-ID: <471535.c3744511560@nixpkgs.nixlore.dev>
In-Reply-To: <471535@nixpkgs.nixlore.dev>
References: <471535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471535#issuecomment-3744511560
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm too interested in this feature, for building Zotero from source. Here's how I managed to overcome it in a WIP branch (I encountered other issues afterwards):
```nix
  # Zotero's src includes many Git submodules which also have `package-lock.json`
  # files. To prefetch the dependencies of them too, we prefetch from all lockfiles
  # in npmDeps' preBuild. The npm cache is content-addressed, so running
  # prefetch-npm-deps multiple times just accumulates packages.
  npmDeps = fetchNpmDeps {
    inherit src;
    name = "${pname}-${version}-npm-deps";
    hash = "sha256-QeYipN/pVlR31SnOz6uvdg0srxYcPITwgfPAER8KsV4=";
    # Prefetch dependencies from all submodule lockfiles
    preBuild = ''
      for lockfile in $(find . -mindepth 2 -name "package-lock.json" -type f); do
        echo "Prefetching dependencies from $lockfile"
        prefetch-npm-deps "$lockfile" "$out"
      done
    '';
    nativeBuildInputs = [
      # Needed really only if `NIX_DEBUG` is set to 1 or 2
      jq
    ];
    # Deduplicate cache index entries. Since we call prefetch-npm-deps multiple
    # times (once per submodule lockfile), the same package URL can be written to
    # the same cache index file multiple times. Without newlines, entries concatenate:
    # hash1<tab>json1hash2<tab>json2. Later, npm-config-hook.sh calls
    # `prefetch-npm-deps --map-cache` which uses split_ascii_whitespace().nth(1),
    # getting "json1hash2" and failing to parse. We detect multi-entry files by
    # counting tabs, and truncate to keep only the first entry.
    postBuild = ''
      echo "Deduplicating cache index entries..."
      for indexfile in $(find "$out/_cacache/index-v5" -type f); do
        tab_count=$(grep -o $'\t' "$indexfile" | wc -l)
        if [[ "$tab_count" -gt 1 ]]; then
          # Extract first two tab-delimited fields: hash and json1hash2
          hash=$(cut -d$'\t' -f1 "$indexfile")
          json_with_extra=$(cut -d$'\t' -f2 "$indexfile")
          # Remove last 40 chars (SHA1 hash of next entry) to get clean json1
          json="''${json_with_extra:0:-40}"
          # Write back only the first entry
          printf '%s\t%s' "$hash" "$json" > "$indexfile"

          # Debug output
          if [[ "''${NIX_DEBUG:-0}" -ge 1 ]]; then
            echo "  Deduplicated: $indexfile (had $tab_count tabs)"
          fi
          if [[ "''${NIX_DEBUG:-0}" -ge 2 ]]; then
            echo "    Package: $(echo "$json" | jq -r '.metadata.url')"
          fi
        fi
      done
    '';
  };
```
