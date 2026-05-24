From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tux-manager: init at 1.0.8
Date: Sun, 24 May 2026 18:35:06 +0000
Message-ID: <510611.rc3295124699@nixpkgs.nixlore.dev>
In-Reply-To: <510611.patch.cc4f6fdfec10@nixpkgs.nixlore.dev>
References: <510611@nixpkgs.nixlore.dev> <510611.patch.cc4f6fdfec10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510611#discussion_r3295124699
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tux-manager/package.nix b/pkgs/by-name/tu/tux-manager/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    cp ${finalAttrs.src}/src/tux_manager_icon.svg $out/share/icons/hicolor/scalable/apps/tux-manager.svg
> +
> +    mkdir -p $out/share/applications
> +    ln -s ${finalAttrs.desktopItem}/share/applications/* $out/share/applications/
> +
> +    runHook postInstall
> +  '';
> +

```suggestion
doInstallCheck = true;

nativeInstallCheckInputs = [ versionCheckHook ];
```

Some check would be good. This just compares `version` and `tuxmanager --version`

Just don't forget to add it as an input ;)
