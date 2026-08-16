From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rtmpdump, tinyalsa, libnice: adopt and fix packaging issues
Date: Sun, 16 Aug 2026 20:38:00 +0000
Message-ID: <551819.rc3792767257@nixpkgs.nixlore.dev>
In-Reply-To: <551819.rc3784499281@nixpkgs.nixlore.dev>
References: <551819@nixpkgs.nixlore.dev> <551819.rc3784499281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551819#discussion_r3792767257
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyalsa/package.nix b/pkgs/by-name/ti/tinyalsa/package.nix
> @@ -1,43 +1,49 @@
> [...]
> +    ninja
>    ];
>  
> -  postPatch = ''
> -    substituteInPlace CMakeLists.txt \
> -      --replace-fail "cmake_minimum_required(VERSION 3.1)" "cmake_minimum_required(VERSION 3.10)"
> -  '';
> +  passthru.tests.pkg-config = testers.hasPkgConfigModules {

Why *wouldn't* we want to update to every commit, if commits are sparse? I'd have suggested `unstableGitUpdater` and called it a day. But now i am curios, would that be a bad idea somehow?
