From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flann: fix build with cmake4, modernize; dartsim: fix build on darwin
Date: Fri, 07 Nov 2025 15:24:38 +0000
Message-ID: <458755.rc2504130153@nixpkgs.nixlore.dev>
In-Reply-To: <458755.rc2502189902@nixpkgs.nixlore.dev>
References: <458755@nixpkgs.nixlore.dev> <458755.rc2502189902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458755#discussion_r2504130153
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dartsim/package.nix b/pkgs/by-name/da/dartsim/package.nix
> @@ -142,6 +142,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    pythonImportsCheck = [ "dartpy" ];
>  
> +  CXXFLAGS = [ "-Wno-deprecated-literal-operator" ];

Do you think we need a code comment for that compiler warning flag? 
I added the error message in the PR and there are logs in the comments marked as outdated but I can add a comment if you think it is needed. Nixpkgs-review was successful on all platforms.
