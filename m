From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: fix hardcoded bwrap path on NixOS
Date: Tue, 31 Mar 2026 14:16:53 +0000
Message-ID: <505210.rc3016226406@nixpkgs.nixlore.dev>
In-Reply-To: <505210.rc3014494615@nixpkgs.nixlore.dev>
References: <505210@nixpkgs.nixlore.dev> <505210.rc3014494615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505210#discussion_r3016226406
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -66,6 +67,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      );
>    };
>  
> +  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    substituteInPlace $(grep -rlF "/usr/bin/bwrap" .) \

@delafthi The hardcoded `/usr/bin/bwrap` paths were removed in openai/codex#15791, which was merged after the v0.116.0 release currently used in Nixpkgs, and indeed after the v0.117.0 release brought in by #503879. So perhaps it'd make sense not to merge this PR and instead just wait for the v0.118.0 release to fix this issue?
