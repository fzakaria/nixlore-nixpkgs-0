From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: add withPlugins
Date: Wed, 10 Jun 2026 16:44:18 +0000
Message-ID: <529920.rc3389977705@nixpkgs.nixlore.dev>
In-Reply-To: <529920.rc3383214125@nixpkgs.nixlore.dev>
References: <529920@nixpkgs.nixlore.dev> <529920.rc3383214125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529920#discussion_r3389977705
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix b/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix
> @@ -0,0 +1,74 @@
> [...]
> +      versionCheckProgramArg = "describe";
> +      doInstallCheck = true;
> +      nativeInstallCheckInputs = nativeInstallCheckInputs ++ [ versionCheckHook ];
> +
> +      # Generate checksums AFTER fixup phase when binary is finalized
> +      postFixup = ''
> +        mv "$out/bin/${src.repo}" "$out/bin/${binName}"
> +        sha256sum "$out/bin/${binName}" | cut -d' ' -f1 > "$out/bin/${binName}_SHA256SUM"

Yes, without it Packer ignores the binary and tries to download it
