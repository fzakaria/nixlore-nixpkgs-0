From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cruise-control: init at 2.5.146
Date: Wed, 30 Sep 2026 11:12:26 +0000
Message-ID: <568598.rc4143919440@nixpkgs.nixlore.dev>
In-Reply-To: <568598.patch.b4bcfc13624f@nixpkgs.nixlore.dev>
References: <568598@nixpkgs.nixlore.dev> <568598.patch.b4bcfc13624f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568598#discussion_r4143919440
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-kafka/generic.nix b/pkgs/servers/apache-kafka/generic.nix
> @@ -16,6 +16,9 @@
>    gnused,
>    ps,
>    nixosTests,
> +
> +  cruise-control,
> +  enableCruiseControl ? false,

This is currently not overridable due to the `callPackages` bit in `all-packages.nix`:
https://github.com/NixOS/nixpkgs/blob/6b72fbfd6239ebd60bc8513bcbf6d0abbe6d79e3/pkgs/top-level/all-packages.nix#L4710-L4714

Could someone help me do the right things here to make it overrideable? Or shall I migrate this to `by-name` as a prerequisite? I believe that should sort this out.
