From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodebb: init at 4.15.1
Date: Mon, 31 Aug 2026 22:40:58 +0000
Message-ID: <556079.rc3899054022@nixpkgs.nixlore.dev>
In-Reply-To: <556079.patch.90784f7ab8c3@nixpkgs.nixlore.dev>
References: <556079@nixpkgs.nixlore.dev> <556079.patch.90784f7ab8c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556079#discussion_r3899054022
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nodebb.nix b/nixos/modules/services/web-apps/nodebb.nix
> @@ -0,0 +1,392 @@
> [...]
> +        serviceConfig = {
> +          Type = "simple";
> +          User = cfg.user;
> +          Group = cfg.group;
> +          StateDirectory = "nodebb";
> +          StateDirectoryMode = "0750";
> +          WorkingDirectory = "/var/lib/nodebb";
> +          ExecStart = "${lib.getExe cfg.package.nodejs} app.js";

no other chance running pkgs.nodebb directly without copying the application into the statedir? haven't seen such an approach elsewhere
