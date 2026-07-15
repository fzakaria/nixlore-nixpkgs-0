From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciidoctor-with-extensions: fix and test diagram generation
Date: Wed, 15 Jul 2026 10:53:33 +0000
Message-ID: <541579.rc3586617341@nixpkgs.nixlore.dev>
In-Reply-To: <541579.patch.9b482a5d7904@nixpkgs.nixlore.dev>
References: <541579@nixpkgs.nixlore.dev> <541579.patch.9b482a5d7904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541579#discussion_r3586617341
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asciidoctor-with-extensions/package.nix b/pkgs/by-name/as/asciidoctor-with-extensions/package.nix
> @@ -3,17 +3,13 @@
> [...]
>    withJava ? true,
>    jre, # Used by asciidoctor-diagram for ditaa and PlantUML
>  }:
>  
>  let
> -  path = lib.makeBinPath (lib.optional withJava jre);
> -in
> -bundlerApp rec {

Please remove the `rec` in a separate commit - it is a stylistic change that shouldn't necessarily be coordinated with the main change of the PR.
