From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shapez-ce: init at 0-unstable-2026-10-16
Date: Fri, 19 Jun 2026 17:36:28 +0000
Message-ID: <436202.rc3443894864@nixpkgs.nixlore.dev>
In-Reply-To: <436202.patch.fa4f071c5dc0@nixpkgs.nixlore.dev>
References: <436202@nixpkgs.nixlore.dev> <436202.patch.fa4f071c5dc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436202#discussion_r3443894864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shapez-ce/package.nix b/pkgs/by-name/sh/shapez-ce/package.nix
> @@ -0,0 +1,204 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/share/
> +    cp -r build_output/standalone/shapez-linux-arm64/resources $out/share/shapez-ce
> +
> +    install -Dm644 electron/favicon.png $out/share/icons/hicolor/512x512/apps/io.shapez.community.png
> +
> +    makeWrapper '${lib.getExe electron}' "$out/bin/${mainProgram}" \

```suggestion
    makeWrapper '${lib.getExe electron}' "$out/bin/shapez-ce" \
```
