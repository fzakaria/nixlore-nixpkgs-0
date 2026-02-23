From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _010editor: add updatescript
Date: Mon, 23 Feb 2026 07:38:50 +0000
Message-ID: <493167.rc2839445033@nixpkgs.nixlore.dev>
In-Reply-To: <493167.patch.f6cd0e205968@nixpkgs.nixlore.dev>
References: <493167@nixpkgs.nixlore.dev> <493167.patch.f6cd0e205968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493167#discussion_r2839445033
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_010editor/package.nix b/pkgs/by-name/_0/_010editor/package.nix
> @@ -105,6 +106,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    updateScript = writeScript "update-010editor" ''
> +      #!/usr/bin/env nix-shell
> +      #!nix-shell -i bash -p curl pcre common-updater-scripts
> +
> +      set -eu -o pipefail
> +
> +      # Expect the text in format of "Version: major.minor.patchlevel
> +      newVersion="$(curl -s https://sweetscape.com/download/010editor/ | pcregrep -o1 'Version: ([0-9]+\.[0-9]+\.[0-9]+)' | sort -u)"

Might as well use `pcre2` since `pcre` is EOL (see [versions section](https://www.pcre.org/)).

```suggestion
      #!nix-shell -i bash -p curl pcre2 common-updater-scripts

      set -eu -o pipefail

      # Expect the text in format of "Version: major.minor.patchlevel
      newVersion="$(curl -s https://sweetscape.com/download/010editor/ | pcre2grep -o1 'Version: ([0-9]+\.[0-9]+\.[0-9]+)' | sort -u)"
```
