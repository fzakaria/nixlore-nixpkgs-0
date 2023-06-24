From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Sat, 24 Jun 2023 19:43:21 +0000
Message-ID: <238557.rc1240927537@nixpkgs.nixlore.dev>
In-Reply-To: <238557.rc1235259464@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev> <238557.rc1235259464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#discussion_r1240927537
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -228,19 +272,12 @@ in
> [...]
> -      ] ++ lib.optional (nixos-option != null) nixos-option;
> -
> -    documentation.man.man-db.skipPackages = [ nixos-version ];
> -
> -    system.build = {
> -      inherit nixos-install nixos-generate-config nixos-option nixos-rebuild nixos-enter;
> -    };
> +      lib.attrValues (lib.mapAttrs (_: tool: tool.package) installerTools);

I think the line becomes very long like this, making it pretty annoying to read when using multiple panes in an editor.
It seems that there's nothing about line length in the editorconfig file, so not sure what's the convention here.
