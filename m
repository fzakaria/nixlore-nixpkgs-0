From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libev: fix cygwin build
Date: Fri, 05 Dec 2025 19:52:19 +0000
Message-ID: <468197.rc2593812812@nixpkgs.nixlore.dev>
In-Reply-To: <468197.rc2593672927@nixpkgs.nixlore.dev>
References: <468197@nixpkgs.nixlore.dev> <468197.rc2593672927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468197#discussion_r2593812812
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libev/package.nix b/pkgs/by-name/li/libev/package.nix
> @@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
>  
>    configureFlags = lib.optional static "LDFLAGS=-static";
>  
> +  makeFlags = lib.optionals (!static && stdenv.hostPlatform.isCygwin) [ "LDFLAGS=-no-undefined" ];

Please add this as code comment so the next person is not confused
