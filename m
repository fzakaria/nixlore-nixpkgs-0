From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cctv-viewer: init at 0.1.9-unstable-2025-06-13
Date: Thu, 14 Aug 2025 01:53:39 +0000
Message-ID: <433424.rc2275089467@nixpkgs.nixlore.dev>
In-Reply-To: <433424.patch.d068f46f9173@nixpkgs.nixlore.dev>
References: <433424@nixpkgs.nixlore.dev> <433424.patch.d068f46f9173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433424#discussion_r2275089467
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cctv-viewer/package.nix b/pkgs/by-name/cc/cctv-viewer/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 cctv-viewer $out/bin/cctv-viewer
> +    install -Dm644 $src/cctv-viewer.desktop $out/share/applications/cctv-viewer.desktop
> +    install -d $out/share/icons/hicolor/scalable/apps
> +    install -Dm644 $src/images/cctv-viewer.svg $out/share/icons/hicolor/scalable/apps/cctv-viewer.svg

```suggestion
    install -D cctv-viewer --target-directory=$out/bin
    install -Dm644 $src/cctv-viewer.desktop --target-directory=$out/share/applications
    install -Dm644 $src/images/cctv-viewer.svg --target-directory=$out/share/icons/hicolor/scalable/apps
```

Cleanup
