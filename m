From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firezone-server: 0-unstable-2025-03-15 -> 0-unstable-2025-08-31
Date: Fri, 05 Sep 2025 13:20:36 +0000
Message-ID: <433162.rc2325085480@nixpkgs.nixlore.dev>
In-Reply-To: <433162.rc2312552644@nixpkgs.nixlore.dev>
References: <433162@nixpkgs.nixlore.dev> <433162.rc2312552644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433162#discussion_r2325085480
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

I don't see another way to do this either. And the ensureClauses should update existing databases, so this should be fine.
