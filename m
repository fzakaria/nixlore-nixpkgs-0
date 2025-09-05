From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firezone-server: 0-unstable-2025-03-15 -> 0-unstable-2025-08-31
Date: Fri, 05 Sep 2025 13:21:43 +0000
Message-ID: <433162.rc2325088983@nixpkgs.nixlore.dev>
In-Reply-To: <433162.patch.a536b2a1d666@nixpkgs.nixlore.dev>
References: <433162@nixpkgs.nixlore.dev> <433162.patch.a536b2a1d666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433162#discussion_r2325088983
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firezone/server.nix b/nixos/modules/services/networking/firezone/server.nix
> @@ -923,9 +923,11 @@ in
>            {
>              name = "firezone";
>              ensureDBOwnership = true;
> +            ensureClauses.superuser = true;
>            }
>          ];
>          ensureDatabases = [ "firezone" ];
> +        settings.wal_level = "logical";

Can you add a comment as to why this is necessary?
