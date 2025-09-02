From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkkc: drop
Date: Tue, 02 Sep 2025 08:23:28 +0000
Message-ID: <437721.rc2315312867@nixpkgs.nixlore.dev>
In-Reply-To: <437721.patch.689bb003be33@nixpkgs.nixlore.dev>
References: <437721@nixpkgs.nixlore.dev> <437721.patch.689bb003be33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437721#discussion_r2315312867
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2553,7 +2553,7 @@ with pkgs;
>  
>      hangul = callPackage ../tools/inputmethods/ibus-engines/ibus-hangul { };
>  
> -    kkc = callPackage ../tools/inputmethods/ibus-engines/ibus-kkc { };
> +    kkc = throw "ibus-engines.kkc has been removed as it depending on libkkc which was removed"; # added 2025-08-28

A throw must be behind a `config.allowAliases` guard.
