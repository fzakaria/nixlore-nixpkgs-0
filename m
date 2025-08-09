From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/audit: fix journald test
Date: Sat, 09 Aug 2025 12:42:22 +0000
Message-ID: <432238.rc2264694848@nixpkgs.nixlore.dev>
In-Reply-To: <432238.patch.439d68b58d5c@nixpkgs.nixlore.dev>
References: <432238@nixpkgs.nixlore.dev> <432238.patch.439d68b58d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432238#discussion_r2264694848
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/audit.nix b/nixos/modules/security/audit.nix
> @@ -16,7 +16,6 @@ let
>    # The order of the fixed rules is determined by augenrules(8)
>    rules = pkgs.writeTextDir "audit.rules" ''
>      -D
> -    -b ${toString cfg.backlogLimit}

We should probably keep this flag to allow changing the backlog limit using `nixos-rebuild switch` at runtime. Probably not a super big deal to have it more rigid, but runtime changes are probably nice to have.
