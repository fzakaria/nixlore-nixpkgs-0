From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-web: init at 5.0.1
Date: Mon, 09 Mar 2026 19:43:58 +0000
Message-ID: <495637.rc2907566598@nixpkgs.nixlore.dev>
In-Reply-To: <495637.rc2907203336@nixpkgs.nixlore.dev>
References: <495637@nixpkgs.nixlore.dev> <495637.rc2907203336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495637#discussion_r2907566598
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3872,7 +3870,9 @@ self: super: with self; {
>  
>    devpi-ldap = callPackage ../development/python-modules/devpi-ldap { };
>  
> -  devpi-server = callPackage ../development/python-modules/devpi-server { };
> +  devpi-server = callPackage ../by-name/de/devpi-server/unwrapped.nix { };

ah yeah, but we actually still have that [here](https://github.com/sarahec/nixpkgs/blob/262e67f9fcfcd8b9720f8400a6d5fc4d7b9c580a/pkgs/by-name/de/devpi-server/package.nix#L4) in this PR. It's just that we need the module in an unwrapped version, so it can be a library dependency and then also need it as an application that can be wrapped. So I think, by-name doesn't help us here.
