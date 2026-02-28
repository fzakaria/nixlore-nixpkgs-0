From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.langgraph-store-mongodb: 0.1.1 -> 0.2.0
Date: Sat, 28 Feb 2026 01:52:01 +0000
Message-ID: <495051.rc2866875820@nixpkgs.nixlore.dev>
In-Reply-To: <495051.rc2866864486@nixpkgs.nixlore.dev>
References: <495051@nixpkgs.nixlore.dev> <495051.rc2866864486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495051#discussion_r2866875820
X-GitHub-Login: sarahec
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

Thank you, done. I didn't know about that option to `nix-update-script`; I've been using `git-updater`. It's good to know.
