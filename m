From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rtmpdump, tinyalsa, libnice: adopt and fix packaging issues
Date: Fri, 14 Aug 2026 14:19:46 +0000
Message-ID: <551819.rc3784499281@nixpkgs.nixlore.dev>
In-Reply-To: <551819.patch.0bd88d4b5d34@nixpkgs.nixlore.dev>
References: <551819@nixpkgs.nixlore.dev> <551819.patch.0bd88d4b5d34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551819#discussion_r3784499281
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

maybe also a passthru update script if we are on unstable here? That'd avoid falling four years behind again, plus you could merge updates via merge bot.
