From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/power-management: add bootCommands and pre-shutdown hooks
Date: Fri, 13 Feb 2026 21:18:20 +0000
Message-ID: <447426.rc2806134869@nixpkgs.nixlore.dev>
In-Reply-To: <447426.patch.59aab770201b@nixpkgs.nixlore.dev>
References: <447426@nixpkgs.nixlore.dev> <447426.patch.59aab770201b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447426#discussion_r2806134869
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
> @@ -70,31 +85,57 @@ in
> [...]
> +
> +      # Service executed after boot
> +      post-boot = {
> +        description = "Post-Boot Actions";
> +        wantedBy = [ "multi-user.target" ];
> +        script = ''
> +          ${cfg.powerUpCommands}
> +          ${cfg.bootCommands}

nit: I'd consider putting `bootCommands` before `powerUpCommands` to keep the same ordering as `resumeCommands`/`powerUpCommands`
