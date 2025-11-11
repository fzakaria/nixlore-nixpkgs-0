From: "justrowingby" <justrowingby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGraalvm: fix native-image on darwin
Date: Tue, 11 Nov 2025 04:22:23 +0000
Message-ID: <448389.rc2512779401@nixpkgs.nixlore.dev>
In-Reply-To: <448389.rc2407929976@nixpkgs.nixlore.dev>
References: <448389@nixpkgs.nixlore.dev> <448389.rc2407929976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448389#discussion_r2512779401
X-GitHub-Login: justrowingby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
> @@ -182,7 +187,7 @@ let
>  
>            wrapProgram $out/bin/native-image \
>              --prefix PATH : ${binPath} \
> -            ${toString (cLibsAsFlags ++ preservedNixVariablesAsFlags)}
> +            --add-flags "${toString (cLibsFlags ++ preservedNixVarFlags ++ checkToolchainFlags)}"

cool. since it's shell safe here due being statically known contents, will leave as is.
