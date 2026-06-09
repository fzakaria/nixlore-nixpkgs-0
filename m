From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: add withPlugins
Date: Tue, 09 Jun 2026 19:15:52 +0000
Message-ID: <529920.rc3383214125@nixpkgs.nixlore.dev>
In-Reply-To: <529920.patch.cd4f09c07965@nixpkgs.nixlore.dev>
References: <529920@nixpkgs.nixlore.dev> <529920.patch.cd4f09c07965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529920#discussion_r3383214125
X-GitHub-Login: RossSmyth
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

Are the sums required?
