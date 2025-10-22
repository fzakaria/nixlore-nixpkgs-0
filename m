From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Wed, 22 Oct 2025 01:24:57 +0000
Message-ID: <445238.rc2450133558@nixpkgs.nixlore.dev>
In-Reply-To: <445238.patch.a806564331be@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.patch.a806564331be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r2450133558
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wanderer.nix b/nixos/modules/services/web-apps/wanderer.nix
> @@ -0,0 +1,300 @@
> [...]
> +      description = "wanderer web app";
> +      after = [
> +        "wanderer.service"
> +        "meilisearch.service"
> +      ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      path = [ pkgs.unionfs-fuse ];

Assuming the package itself is using this program, is there a reason why it shouldn't injected in the package instead?
