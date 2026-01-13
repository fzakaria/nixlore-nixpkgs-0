From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: correct and simplify canExecute condition regarding march
Date: Tue, 13 Jan 2026 10:49:15 +0000
Message-ID: <479638.rc2685860547@nixpkgs.nixlore.dev>
In-Reply-To: <479638.patch.38be8c6c9bbb@nixpkgs.nixlore.dev>
References: <479638@nixpkgs.nixlore.dev> <479638.patch.38be8c6c9bbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479638#discussion_r2685860547
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -102,13 +102,10 @@ let
>              # assume compatible cpu have all the instructions included
>              final.parsed.cpu == platform.parsed.cpu
>              ->
> -              # if both have gcc.arch defined, check whether final can execute the given platform
> +              # if platform has gcc.arch, final must also have and can execute the gcc.arch of platform

To explain this: `final` is the platform invoking `canExecute` and `platform` is the platform to compare with.
