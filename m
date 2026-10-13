From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Tue, 13 Oct 2026 23:53:48 +0000
Message-ID: <438725.rc4265315054@nixpkgs.nixlore.dev>
In-Reply-To: <438725.rc4264006817@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.rc4264006817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r4265315054
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/atlantis.nix b/nixos/modules/services/web-apps/atlantis.nix
> @@ -0,0 +1,215 @@
> [...]
> +        wantedBy = [ "multi-user.target" ];
> +      };
> +
> +      paths.atlantis-credentials = lib.mkIf (restartPaths != [ ]) {
> +        description = "Watch credentials and environment file for Atlantis";
> +        wantedBy = [ "atlantis.service" ];
> +        pathConfig = {
> +          PathChanged = restartPaths;

I’d say let’s not block on the symlink issue.
