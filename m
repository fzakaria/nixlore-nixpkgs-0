From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: add withPlugins
Date: Wed, 10 Jun 2026 20:12:23 +0000
Message-ID: <529920.rc3391222719@nixpkgs.nixlore.dev>
In-Reply-To: <529920.patch.cd4f09c07965@nixpkgs.nixlore.dev>
References: <529920@nixpkgs.nixlore.dev> <529920.patch.cd4f09c07965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529920#discussion_r3391222719
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix b/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix
> @@ -0,0 +1,87 @@
> [...]
> +      nativeInstallCheckInputs = nativeInstallCheckInputs ++ [ versionCheckHook ];
> +
> +      # Generate checksums AFTER fixup phase when binary is finalized
> +      postFixup =
> +        prevAttrs.postFixup or ''
> +          mv "$out/bin/${src.repo}" "$out/bin/${binName}"
> +          sha256sum "$out/bin/${binName}" | cut -d' ' -f1 > "$out/bin/${binName}_SHA256SUM"
> +        '';

Since the `SHA256SUM` file is required, do not allow it to be overridable. Or else a user could mess it up. 
```suggestion
      # Generate checksums AFTER fixup phase when binary is finalized
      postFixup =
        prevAttrs.postFixup + ''
          mv "$out/bin/${src.repo}" "$out/bin/${binName}"
          sha256sum "$out/bin/${binName}" | cut -d' ' -f1 > "$out/bin/${binName}_SHA256SUM"
        '';
```
