From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flann: fix build with cmake4, modernize; dartsim: fix build on darwin
Date: Fri, 07 Nov 2025 15:50:13 +0000
Message-ID: <458755.rc2504256650@nixpkgs.nixlore.dev>
In-Reply-To: <458755.rc2502189902@nixpkgs.nixlore.dev>
References: <458755@nixpkgs.nixlore.dev> <458755.rc2502189902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458755#discussion_r2504256650
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dartsim/package.nix b/pkgs/by-name/da/dartsim/package.nix
> @@ -142,6 +142,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    pythonImportsCheck = [ "dartpy" ];
>  
> +  CXXFLAGS = [ "-Wno-deprecated-literal-operator" ];

If this is only on darwin (or clang), I think this should at least use `lib.optional`, because otherwise the next person working on that package will try to remove this and see that on linux it work without, and thus think this is not needed anymore. With the optional, we can at least document in which case this is known to fail and need a workaround.

The best solution would be to report that failure upstream and add a comment with a link to the upstream issue I think, but I'm fine if we don't take this extra step in this PR.
