From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: allow edition to be overridden
Date: Sun, 28 Jun 2026 08:14:39 +0000
Message-ID: <526560.rc3487572722@nixpkgs.nixlore.dev>
In-Reply-To: <526560.rc3486917040@nixpkgs.nixlore.dev>
References: <526560@nixpkgs.nixlore.dev> <526560.rc3486917040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526560#discussion_r3487572722
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
> @@ -15,6 +16,12 @@ assert lib.assertOneOf "databaseType" databaseType [
>    "pg"
>  ];
>  
> +assert lib.assertOneOf "edition" edition [
> +  "enterprise"

I think we're fine here, since we're not actually vendoring it, just checking if it's correctly configured. If a user wants to use EE they need to explicitly override the edition input (at the very least). We're not providing an extra package, just making it easier to override
