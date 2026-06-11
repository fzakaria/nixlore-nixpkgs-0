From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: add withPlugins
Date: Thu, 11 Jun 2026 09:38:50 +0000
Message-ID: <529920.rc3394836602@nixpkgs.nixlore.dev>
In-Reply-To: <529920.rc3391222719@nixpkgs.nixlore.dev>
References: <529920@nixpkgs.nixlore.dev> <529920.rc3391222719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529920#discussion_r3394836602
X-GitHub-Login: jlesquembre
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

Good point, done!
