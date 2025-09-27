From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xo: drop
Date: Sat, 27 Sep 2025 21:20:34 +0000
Message-ID: <446688.rc2384343870@nixpkgs.nixlore.dev>
In-Reply-To: <446688.patch.76340b375138@nixpkgs.nixlore.dev>
References: <446688@nixpkgs.nixlore.dev> <446688.patch.76340b375138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446688#discussion_r2384343870
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2695,6 +2695,7 @@ mapAliases {
>    xmlroff = throw "'xmlroff' has been removed as it is unmaintained and broken"; # Added 2025-05-18
>    xmr-stak = throw "xmr-stak has been removed from nixpkgs because it was broken"; # Added 2024-07-15
>    xmake-core-sv = throw "'xmake-core-sv' has been removed, use 'libsv' instead"; # Added 2024-10-10
> +  xo = throw "Use 'dbtpl' instead of 'xo'"; # Added 2025-09-28

If it is exactly the same, this shouldn't need manual intervention, and there should be no need to throw:
```suggestion
  xo = lib.warnOnInstantiate "'xo' has been renamed to 'dbtpl'" dbtpl; # Added 2025-09-28
```
