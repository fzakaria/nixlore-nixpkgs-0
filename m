From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hare: modified hook: added support for tools; hare-update: init at 0.26.0.0
Date: Mon, 29 Jun 2026 20:59:45 +0000
Message-ID: <536666.rc3494675309@nixpkgs.nixlore.dev>
In-Reply-To: <536666.r4595314675@nixpkgs.nixlore.dev>
References: <536666@nixpkgs.nixlore.dev> <536666.r4595314675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536666#discussion_r3494675309
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7048,6 +7050,7 @@ with pkgs;
>    ### DEVELOPMENT / HARE
>  
>    hareHook = callPackage ../by-name/ha/hare/hook.nix { };
> +  hareToolsHook = callPackage ../by-name/ha/haretoolshook/package.nix { };

Please remove from all-packages, this doesn't do anything and just makes it harder to change. Things in `by-name` are automatically added to the top-level scope.
