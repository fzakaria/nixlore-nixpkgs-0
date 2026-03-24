From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autokey-wayland: init at 0.97.4
Date: Tue, 24 Mar 2026 22:08:46 +0000
Message-ID: <502762.rc2984553039@nixpkgs.nixlore.dev>
In-Reply-To: <502762.patch.529ae2bbbd17@nixpkgs.nixlore.dev>
References: <502762@nixpkgs.nixlore.dev> <502762.patch.529ae2bbbd17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502762#discussion_r2984553039
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autokey-wayland/package.nix b/pkgs/by-name/au/autokey-wayland/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath finalAttrs.runtimeDeps}
> +      --prefix QT_PLUGIN_PATH : "${libsForQt5.qtbase.bin}/${libsForQt5.qtbase.qtPluginPrefix}"
> +      --prefix QT_PLUGIN_PATH : "${libsForQt5.qtwayland.bin}/${libsForQt5.qtbase.qtPluginPrefix}"
> +    )
> +  '';
> +
> +  doCheck = false;
> +

```suggestion
  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
```

This would work if you set `meta.mainProgram` to be `autokey-headless` instead.
