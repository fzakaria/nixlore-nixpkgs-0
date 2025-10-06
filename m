From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGraalvm: fix native-image on darwin
Date: Mon, 06 Oct 2025 18:42:04 +0000
Message-ID: <448389.rc2407929976@nixpkgs.nixlore.dev>
In-Reply-To: <448389.patch.006ab01d64a7@nixpkgs.nixlore.dev>
References: <448389@nixpkgs.nixlore.dev> <448389.patch.006ab01d64a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448389#discussion_r2407929976
X-GitHub-Login: lf-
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

this is concatenating these with spaces, impl makes sense to me.

fyi: this is *probably*, for cases where these aren't statically known to be shell safe (i.e. not here) best done with `lib.escapeShellArg` *on the result of* `lib.escapeShellArgs` for the actual individual flags https://github.com/nixos/nixpkgs/blob/b3b0fd266bbed6b1a5a12a0825c53d1aa9f02755/lib/strings.nix#L1179-L1206. This is because I believe that `--add-flags` takes a single arg for a string which is then treated in shell syntax itself to get the actual final args, but I might be mistaken on whether this is fully expanded vs dequoted/shell-split.
