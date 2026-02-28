From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.langgraph-store-mongodb: 0.1.1 -> 0.2.0
Date: Sat, 28 Feb 2026 01:46:21 +0000
Message-ID: <495051.rc2866864486@nixpkgs.nixlore.dev>
In-Reply-To: <495051.patch.00614791221a@nixpkgs.nixlore.dev>
References: <495051@nixpkgs.nixlore.dev> <495051.patch.00614791221a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495051#discussion_r2866864486
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph-store-mongodb/default.nix b/pkgs/development/python-modules/langgraph-store-mongodb/default.nix
> @@ -40,11 +40,14 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "langgraph.store.mongodb" ];
>  
> +  # updater script selects wrong tag
> +  passthru.skipBulkUpdate = true;

Would you like to add `passthru.updateScript = nix-update-script { extraArgs = ["-vr" "libs/langgraph-store-mongodb/v(.*)"]; }` (or another update script)? (non-blocking, of course, but could make your life a bit easier in the future :) )
