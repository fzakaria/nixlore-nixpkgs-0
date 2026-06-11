From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: build sevenzipjbinding on aarch64-darwin
Date: Thu, 11 Jun 2026 22:18:03 +0000
Message-ID: <525313.rc3399509672@nixpkgs.nixlore.dev>
In-Reply-To: <525313.rc3398968087@nixpkgs.nixlore.dev>
References: <525313@nixpkgs.nixlore.dev> <525313.rc3398968087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525313#discussion_r3399509672
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
> @@ -15,6 +17,7 @@
>    ghidra-extensions,
>    python3,
>    python3Packages,
> +  zulu8,

This old `sevenzipjbinding` release still uses `javah` and compiles with `-source 1.5 -target 1.5`. `javah` was removed after JDK 8, and modern `javac` rejects source/target 1.5

So newer Zulu fails too. I used `zulu8` because it’s the available Darwin JDK 8
