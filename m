From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.makeAlias: init with by-name support
Date: Sun, 21 Sep 2025 15:59:50 +0000
Message-ID: <442066.rc2366289187@nixpkgs.nixlore.dev>
In-Reply-To: <442066.rc2366274927@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev> <442066.rc2366274927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066#discussion_r2366289187
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1958,7 +1955,6 @@ mapAliases {
>    pgroonga = throw "'pgroonga' has been removed. Use 'postgresqlPackages.pgroonga' instead."; # Added 2025-07-19
>    pgtap = throw "'pgtap' has been removed. Use 'postgresqlPackages.pgtap' instead."; # Added 2025-07-19
>    plv8 = throw "'plv8' has been removed. Use 'postgresqlPackages.plv8' instead."; # Added 2025-07-19
> -  postcss-cli = throw "postcss-cli has been removed because it was broken"; # added 2025-03-24

Yes, because it's exactly the case that would hit `abort`. The `throw` as added in 2025-03, so needs to be removed in 25.11 - so right now. This is done in separate commits, it is first moved to an alias, which is then confirmed to hit the `abort` - and then later removed in a second commit to clean that up. This shows how this workflow would work at branch-off.
