From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmlrpc_c: enable __structuredAttrs, strictDeps
Date: Tue, 21 Jul 2026 20:39:15 +0000
Message-ID: <544244.rc3625549282@nixpkgs.nixlore.dev>
In-Reply-To: <544244.patch.77aa4da574ec@nixpkgs.nixlore.dev>
References: <544244@nixpkgs.nixlore.dev> <544244.patch.77aa4da574ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544244#discussion_r3625549282
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmlrpc_c/package.nix b/pkgs/by-name/xm/xmlrpc_c/package.nix
> @@ -43,12 +48,18 @@ stdenv.mkDerivation rec {
>      "--enable-libxml2-backend"
>    ];
>  
> +  preConfigure = ''
> +    export PATH="${lib.getDev curl}/bin:${lib.getDev libxml2}/bin:$PATH"

I noticed a bit late the use of lib.getDev, so using makeBinPath didn't become as clean as I initially thought. But I still think I'd write it like this: `export PATH=${lib.makeBinPath [ (lib.getDev curl) (lib.getDev libxml2) ]}:$PATH`. No strong opinion though.
