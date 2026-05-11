From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iortcw: 1.51c -> 1.51d
Date: Mon, 11 May 2026 23:53:29 +0000
Message-ID: <518405.rc3222844508@nixpkgs.nixlore.dev>
In-Reply-To: <518405@nixpkgs.nixlore.dev>
References: <518405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518405#discussion_r3222844508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/iortcw/sp.nix b/pkgs/by-name/io/iortcw/sp.nix
> @@ -65,16 +77,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    cd $out/opt/iortcw
> +
> +    for name in iowolfded iowolfsp iowolfmp; do
> +      for exe in "$name".*; do
> +        [ -e "$exe" ] || continue
> +        mv "$exe" "$name"
> +        break
> +      done

This is weird. We should know beforehand which binaries need fixing and which do not. Lets make this explicit.
