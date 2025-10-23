From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antec-flux-pro-display: init at 1.0
Date: Thu, 23 Oct 2025 16:26:39 +0000
Message-ID: <454768.rc2455905514@nixpkgs.nixlore.dev>
In-Reply-To: <454768.patch.447af150ede7@nixpkgs.nixlore.dev>
References: <454768@nixpkgs.nixlore.dev> <454768.patch.447af150ede7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454768#discussion_r2455905514
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antec-flux-pro/package.nix b/pkgs/by-name/an/antec-flux-pro/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +      --replace "PathBuf::from(\"/etc/antec-flux-pro-display\");" \
> +      "PathBuf::from(\"$out/etc/antec-flux-pro-display\");"
> +  '';
> +
> +  postInstall = ''
> +    install -Dm644 ${finalAttrs.udevRules} $udev/lib/udev/rules.d/70-antec-flux-pro.rules
> +    install -D ${finalAttrs.configFile} $out/etc/antec-flux-pro-display/config.conf
> +  '';

This avoids making 2 extra derivations.

```suggestion
  udevRules = ''
    SUBSYSTEM=="usb", ATTR{idVendor}=="2022", ATTR{idProduct}=="0522", GROUP="plugdev", TAG+="uaccess"
  '';
  configFile = ''
    cpu_device=${cpu_device}
    cpu_temp_type=${cpu_temp_type}
    gpu_device=${gpu_device}
    gpu_temp_type=${gpu_temp_type}
    update_interval=1000
  '';
  passAsFile = [ "udevRules" "configFile" ];

  # Replace hardcoded config path with path to nix store
  postPatch = ''
    substituteInPlace src/main.rs \
      --replace "PathBuf::from(\"/etc/antec-flux-pro-display\");" \
      "PathBuf::from(\"$out/etc/antec-flux-pro-display\");"
  '';

  postInstall = ''
    install -Dm644 "$udevRulesPath" $udev/lib/udev/rules.d/70-antec-flux-pro.rules
    install -D "$configFilePath" $out/etc/antec-flux-pro-display/config.conf
  '';
```
