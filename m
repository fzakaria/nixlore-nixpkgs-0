From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keeper-commander: init at 18.1.12
Date: Wed, 09 Dec 2026 15:51:29 +0000
Message-ID: <599253.rc4859325374@nixpkgs.nixlore.dev>
In-Reply-To: <599253.patch.fd2049b79008@nixpkgs.nixlore.dev>
References: <599253@nixpkgs.nixlore.dev> <599253.patch.fd2049b79008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599253#discussion_r4859325374
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209155129.CABrB8w_hOL9phWnjLLwdXluOPovfbyfdEctHgfKZ8Q@z>

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9346,6 +9346,16 @@ self: super: with self; {
>  
>    keepalive = callPackage ../development/python-modules/keepalive { };
>  
> +  keeper-mlkem = callPackage ../development/python-modules/keeper-mlkem { };
> +
> +  keeper-pam-webrtc-rs = callPackage ../development/python-modules/keeper-pam-webrtc-rs {
> +    inherit (pkgs) zstd;
> +  };

That's odd. you normally didn't need to especially inherit (pkgs) into a package call, because it's globally available in `nixpkgs`. What happens, if you delete the `inherit` statement?
