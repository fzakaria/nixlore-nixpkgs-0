From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patroni: cleanup and split deps into optional-dependencies (among other pre-requisite items)
Date: Wed, 21 Jan 2026 15:14:21 +0000
Message-ID: <480738.rc2713023486@nixpkgs.nixlore.dev>
In-Reply-To: <480738.rc2704100623@nixpkgs.nixlore.dev>
References: <480738@nixpkgs.nixlore.dev> <480738.rc2704100623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480738#discussion_r2713023486
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/patroni/package.nix b/pkgs/by-name/pa/patroni/package.nix
> @@ -1,55 +1,83 @@
> [...]
> -  versionCheckHook,
> -  nixosTests,
>    nix-update-script,
> -  writableTmpDirAsHomeHook,
> +  nixosTests,
> +  versionCheckHook,
> +
> +  # upstream requires one of: pyscopg, psycopg2, psycopg2-binary

I've removed the flag in favour of `extras`, but retained the default.
