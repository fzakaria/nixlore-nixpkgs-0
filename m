From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-talk-desktop: add darwin support
Date: Fri, 21 Nov 2025 13:50:25 +0000
Message-ID: <442932.rc2549827550@nixpkgs.nixlore.dev>
In-Reply-To: <442932.patch.b031816f58e7@nixpkgs.nixlore.dev>
References: <442932@nixpkgs.nixlore.dev> <442932.patch.b031816f58e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442932#discussion_r2549827550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
> @@ -21,97 +21,139 @@
> [...]
> +
> +    installPhase = ''
> +      runHook preInstall
> +
> +      mkdir -p $out/{Applications,bin}
> +      mv Nextcloud\ Talk.app/Contents $out/Applications/
> +
> +      makeWrapper $out/Applications/Contents/MacOS/Nextcloud\ Talk $out/bin/${pname}

```suggestion
      makeWrapper $out/Applications/Contents/MacOS/Nextcloud\ Talk $out/bin/nextcloud-talk-desktop
```
this is an anti pattern we do not want to continue keep using
