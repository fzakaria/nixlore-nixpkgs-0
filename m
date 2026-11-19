From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyodialog: 9.4 -> 10.1
Date: Thu, 19 Nov 2026 17:19:31 +0000
Message-ID: <526756.rc4632437777@nixpkgs.nixlore.dev>
In-Reply-To: <526756.patch.0bdf3b4dc5e5@nixpkgs.nixlore.dev>
References: <526756@nixpkgs.nixlore.dev> <526756.patch.0bdf3b4dc5e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526756#discussion_r4632437777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-kyodialog/update.sh b/pkgs/by-name/cu/cups-kyodialog/update.sh
> @@ -0,0 +1,92 @@
> [...]
> +    flake = builtins.getFlake \"$repo_root\";
> +    pkg = flake.legacyPackages.\"$system\".\"$attr\";
> +    pos = builtins.unsafeGetAttrPos \"version\" pkg;
> +    outPath = toString flake.outPath;
> +    relFile = builtins.substring (builtins.stringLength outPath) (-1) pos.file;
> +  in
> +  relFile + \"\n\" + pkg.version + \"\n\" + pkg.src.url + \"\n\" + pkg.src.outputHash
> +")

why are we going through flakes here? We can just import the repos root default.nix.
