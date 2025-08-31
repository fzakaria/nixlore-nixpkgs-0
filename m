From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firezone-server: 0-unstable-2025-03-15 -> 0-unstable-2025-08-31
Date: Sun, 31 Aug 2025 17:12:11 +0000
Message-ID: <433162.rc2312552644@nixpkgs.nixlore.dev>
In-Reply-To: <433162.patch.a536b2a1d666@nixpkgs.nixlore.dev>
References: <433162@nixpkgs.nixlore.dev> <433162.patch.a536b2a1d666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433162#discussion_r2312552644
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firezone/server.nix b/nixos/modules/services/networking/firezone/server.nix
> @@ -923,9 +923,11 @@ in
>            {
>              name = "firezone";
>              ensureDBOwnership = true;
> +            ensureClauses.superuser = true;

Not quite sure what to do here. Firezone needs superuser access to the database now. I feel kinda weird just giving it like this, but then I don't think there is a good alternative.

Also not sure if this changing of database options is possibly dangerous? I don't think so but the I'm not a postgres expert.
