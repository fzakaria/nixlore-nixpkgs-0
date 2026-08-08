From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: verify that capabilities strings are valid
Date: Sat, 08 Aug 2026 14:47:15 +0000
Message-ID: <502310.rc3740891442@nixpkgs.nixlore.dev>
In-Reply-To: <502310.patch.6b93582064b5@nixpkgs.nixlore.dev>
References: <502310@nixpkgs.nixlore.dev> <502310.patch.6b93582064b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502310#discussion_r3740891442
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -361,19 +361,17 @@ in
>  
>      ###### wrappers consistency checks
>      system.checks = lib.singleton (
> -      pkgs.runCommand "ensure-all-wrappers-paths-exist"
> +      pkgs.runCommandLocal "ensure-all-wrappers-paths-exist"

Actually, one last comment: the name of this drv is nonsensical now
