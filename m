From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rtmpdump, tinyalsa, libnice: adopt and fix packaging issues
Date: Sun, 16 Aug 2026 21:26:32 +0000
Message-ID: <551819.rc3792858183@nixpkgs.nixlore.dev>
In-Reply-To: <551819.rc3784499281@nixpkgs.nixlore.dev>
References: <551819@nixpkgs.nixlore.dev> <551819.rc3784499281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551819#discussion_r3792858183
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

Oooh, nice, I simply never came across `unstableGitUpdater` until you mentioned here- thanks, I've added it as an updateScript.
Regarding updating to every new commit: Yes, you're right. (I think I didn't really articulate my concern exactly, I was thinking along the lines of how to specify "update to any new commit and rewrite the unstable version suffix accordingly", and I wasn't quite sure how to tell nix-update to do that, but `unstableGitUpdater` does exactly the right thing, so it's not an issue.)
