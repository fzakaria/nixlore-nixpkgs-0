From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] floorp: drop, replace with floorp-bin; init at 12.1.4
Date: Thu, 04 Sep 2025 14:11:23 +0000
Message-ID: <439994.rc2322329533@nixpkgs.nixlore.dev>
In-Reply-To: <439994.patch.02794ad4d56a@nixpkgs.nixlore.dev>
References: <439994@nixpkgs.nixlore.dev> <439994.patch.02794ad4d56a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439994#discussion_r2322329533
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/floorp-bin-unwrapped/update.sh b/pkgs/by-name/fl/floorp-bin-unwrapped/update.sh
> @@ -0,0 +1,61 @@
> [...]
> +
> +if [[ "$currentVersion" == "$latestVersion" ]]; then
> +    echo "Floorp is up-to-date: ${currentVersion}"
> +    exit 0
> +fi
> +
> +hashes="$(mktemp)"
> +curl --silent --location -o "$hashes" "https://github.com/$owner/$repo/releases/download/$latestTag/hashes.txt"

In order to get the URLs to the artifacts in combination with the hashes, I'd recommend using `jq` on the output of `curl https://api.github.com/repos/floorp-projects/floorp/releases/latest` instead of parsing their weird `hashes.txt` format. You could generate an entire `sources.json` with:
```bash
curl https://api.github.com/repos/floorp-projects/floorp/releases/latest \
    | jq '
        {
            version: .tag_name[1:],
            sources: (
                .assets 
                    | map(select(.name | (endswith(".tar.xz") or endswith(".dmg"))) 
                          | {url: .browser_download_url, sha256: (.digest | split(":").[1])})
                    | map({
                        key: .url | 
                            if contains("aarch64") then
                                "aarch64-linux"
                            elif contains("amd64") then
                                "x86_64-linux"
                            elif contains("macOS") then
                                "darwin"
                            else null end,
                        value: .
                    })
                    | from_entries
            )
        }
    ' > "$dirname/sources.json"
```

(welp, I wanted to write a small jq query but ended up rewriting all of this update script 😅 )

This yields:
```json
{
  "version": "12.1.4",
  "sources": {
    "aarch64-linux": {
      "url": "https://github.com/Floorp-Projects/Floorp/releases/download/v12.1.4/floorp-linux-aarch64.tar.xz",
      "sha256": "3221bc1299edacf061f0c66a3543532fd67ef0b7f998f4c41b4c7f062f79685b"
    },
    "x86_64-linux": {
      "url": "https://github.com/Floorp-Projects/Floorp/releases/download/v12.1.4/floorp-linux-amd64.tar.xz",
      "sha256": "86a5d86a52f3778ca3d3b7b250c3e36820ab792232e8dd8cd4482586e9c1f2f1"
    },
    "darwin": {
      "url": "https://github.com/Floorp-Projects/Floorp/releases/download/v12.1.4/floorp-macOS-universal.dmg",
      "sha256": "482723722b6bab68ce5353d49502b1db6d3d43d3f918de273ef8de77c5d7f03a"
    }
  }
}
```
