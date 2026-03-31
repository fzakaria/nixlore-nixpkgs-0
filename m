From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: fix hardcoded bwrap path on NixOS
Date: Tue, 31 Mar 2026 18:00:20 +0000
Message-ID: <505210.rc3017463453@nixpkgs.nixlore.dev>
In-Reply-To: <505210.rc3014494615@nixpkgs.nixlore.dev>
References: <505210@nixpkgs.nixlore.dev> <505210.rc3014494615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505210#discussion_r3017463453
X-GitHub-Login: delafthi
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

Yeah, we would need to add bubblewrap to `PATH` alongside `ripgrep`. As said before, I would prefer that.
