From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: fix hardcoded bwrap path on NixOS
Date: Tue, 31 Mar 2026 08:58:43 +0000
Message-ID: <505210.rc3014494615@nixpkgs.nixlore.dev>
In-Reply-To: <505210.patch.5790e27c41a2@nixpkgs.nixlore.dev>
References: <505210@nixpkgs.nixlore.dev> <505210.patch.5790e27c41a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505210#discussion_r3014494615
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

Are there many files which have to be patched? Using grep here seems to me a bit unclear which files will be patched - I would prefer to explicitly name the files.

[A quick search in codex's repo](https://github.com/search?q=repo%3Aopenai%2Fcodex%20%2Fusr%2Fbin%2Fbwrap&type=code) shows me that there is no `/usr/bin/bwrap` defined in codex (except one match in a spec file) - I assume the path must originate from elsewhere. I wonder if we could provide `bubblewrap` without patching?
