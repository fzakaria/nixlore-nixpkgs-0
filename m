From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rtmpdump, tinyalsa, libnice: adopt and fix packaging issues
Date: Sun, 16 Aug 2026 15:56:05 +0000
Message-ID: <551819.rc3792160577@nixpkgs.nixlore.dev>
In-Reply-To: <551819.rc3784499281@nixpkgs.nixlore.dev>
References: <551819@nixpkgs.nixlore.dev> <551819.rc3784499281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551819#discussion_r3792160577
X-GitHub-Login: hesiod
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

I've looked into this, but a simple `nix-update-script { }` will simply update to version 2.0.0, dropping the unstable suffix. I'm not really sure if there's a simple heuristic that would reliably detect upstream updates, and it doesn't make sense to just update to any new upstream commit. Can you think of an approach here? Otherwise I'd say let's avoid a flaky update script.
