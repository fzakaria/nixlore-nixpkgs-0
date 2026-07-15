From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciidoctor-with-extensions: fix and test diagram generation
Date: Wed, 15 Jul 2026 10:52:27 +0000
Message-ID: <541579.rc3586610705@nixpkgs.nixlore.dev>
In-Reply-To: <541579.patch.9b482a5d7904@nixpkgs.nixlore.dev>
References: <541579@nixpkgs.nixlore.dev> <541579.patch.9b482a5d7904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541579#discussion_r3586610705
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asciidoctor-with-extensions/package.nix b/pkgs/by-name/as/asciidoctor-with-extensions/package.nix
> @@ -22,18 +18,27 @@ bundlerApp rec {
> [...]
>  
>    nativeBuildInputs = [ makeWrapper ];
> -
> -  postBuild = lib.optionalString (path != "") (
> +  postBuild = lib.optionalString withJava (
>      lib.concatMapStrings (exe: ''
> -      wrapProgram $out/bin/${exe} \
> -        --prefix PATH : ${path}

Why is this not needed all of a sudden?
