From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patroni: cleanup and split deps into optional-dependencies (among other pre-requisite items)
Date: Mon, 19 Jan 2026 10:54:34 +0000
Message-ID: <480738.rc2704250545@nixpkgs.nixlore.dev>
In-Reply-To: <480738.rc2704100623@nixpkgs.nixlore.dev>
References: <480738@nixpkgs.nixlore.dev> <480738.rc2704100623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480738#discussion_r2704250545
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

I wanted it to be a choice because it's provided as an optional dependency and the Nix expression should reflect that. Adding it into `dependencies` means I need to jump through hoops to remove version 3 if I want version 2.

I'm fine with removing `psycopg-binary` specifically and leaving the choice only between version 2 and 3.
