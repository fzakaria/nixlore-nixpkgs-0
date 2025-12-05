From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: fix cross-build failure by disabling s3-aws-auth
Date: Fri, 05 Dec 2025 20:24:17 +0000
Message-ID: <468205.rc2593893523@nixpkgs.nixlore.dev>
In-Reply-To: <468205.rc2593843706@nixpkgs.nixlore.dev>
References: <468205@nixpkgs.nixlore.dev> <468205.rc2593843706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468205#discussion_r2593893523
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/modular/src/libstore/package.nix b/pkgs/tools/package-management/nix/modular/src/libstore/package.nix
> @@ -52,6 +56,9 @@ mkMesonLibrary (finalAttrs: {
>      (lib.mesonEnable "seccomp-sandboxing" stdenv.hostPlatform.isLinux)
>      (lib.mesonBool "embedded-sandbox-shell" embeddedSandboxShell)
>    ]
> +  ++ lib.optional (lib.versionAtLeast (lib.versions.majorMinor version) "2.33") (

That option got renamed at the same time and doesn't exist before 2.33, so I thought this was best.
