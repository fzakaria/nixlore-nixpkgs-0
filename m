From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flann: fix build with cmake4, modernize; dartsim: fix build on darwin
Date: Fri, 07 Nov 2025 09:09:17 +0000
Message-ID: <458755.rc2502232870@nixpkgs.nixlore.dev>
In-Reply-To: <458755.rc2502189902@nixpkgs.nixlore.dev>
References: <458755@nixpkgs.nixlore.dev> <458755.rc2502189902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458755#discussion_r2502232870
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

Sorry, I am about to! I'm running nixpkgs-review-gha to confirm but this fixed the build on Darwin for me.
