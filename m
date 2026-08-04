From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.mkhl.shfmt: do not set default `shfmt` path
Date: Tue, 04 Aug 2026 11:35:22 +0000
Message-ID: <549057.rc3711946981@nixpkgs.nixlore.dev>
In-Reply-To: <549057.patch.bfbe5ae48471@nixpkgs.nixlore.dev>
References: <549057@nixpkgs.nixlore.dev> <549057.patch.bfbe5ae48471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549057#discussion_r3711946981
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/mkhl.shfmt/default.nix b/pkgs/applications/editors/vscode/extensions/mkhl.shfmt/default.nix
> @@ -13,10 +11,9 @@ vscode-utils.buildVscodeMarketplaceExtension {
> [...]
>  
> -  postInstall = ''
> -    cd "$out/$installPrefix"
> -    ${lib.getExe jq} '.contributes.configuration.properties."shfmt.executablePath".default = "${lib.getExe shfmt}"' package.json | ${lib.getExe' moreutils "sponge"} package.json
> -  '';
> +  buildInputs = [
> +    shfmt
> +  ];

Note that, by itself, this `buildInputs` setting does nothing. I'm guessing you copied this from what you saw in #549024? In that PR, the `buildInputs` in the final package only works in combination with the patching done earlier.
