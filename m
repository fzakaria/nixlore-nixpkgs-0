From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Fri, 11 Sep 2026 12:37:36 +0000
Message-ID: <544993.rc3989173263@nixpkgs.nixlore.dev>
In-Reply-To: <544993.patch.78d12f54ec83@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.patch.78d12f54ec83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r3989173263
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide-server/default.nix b/pkgs/development/rocq-modules/rocqide-server/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    dune runtest -p ${opam-name} -j $NIX_BUILD_CORES
> +    runHook postCheck
> +  '';
> +
> +  createFindlibDestdir = true;
> +  # Override the whole installPhase since useDune=true still uses broken `coq`
> +  # related commands that fail currently
> +  # [/pkgs/build-support/rocq/default.nix#L225]

Maybe you should use a permalink instead (`https://github.com/NixOS/nixpkgs/blob/165516796fd99d191cfa5aa4f4106d892a8bf546/pkgs/build-support/rocq/default.nix#L256`) because the line number is not the same anymore.
Also, I'm surprised by what you described in https://github.com/NixOS/nixpkgs/pull/544993#discussion_r3670325584, but I am no Dune expert. Maybe @vbgl would have a clue.
