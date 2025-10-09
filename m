From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pmount: init module
Date: Thu, 09 Oct 2025 04:22:12 +0000
Message-ID: <439935.rc2415531937@nixpkgs.nixlore.dev>
In-Reply-To: <439935.patch.5054f454a0b4@nixpkgs.nixlore.dev>
References: <439935@nixpkgs.nixlore.dev> <439935.patch.5054f454a0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439935#discussion_r2415531937
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/pmount.nix b/nixos/modules/programs/pmount.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "root";
> +    group = "root";
> +    source = getExe' package command;
> +  };
> +in
> +{
> +  options.programs.pmount = {
> +    enable = mkEnableOption ''

`mkEnableOption` is a bit weird, it prepends `Whether to enable` in front. This description becomes `Whether to enable pmount (policy mount) allows normal users ...`.

Also, it appends a `.` at the end.
