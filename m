From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: separate `writeNu`'s shebang from script contents
Date: Fri, 24 Jul 2026 05:36:11 +0000
Message-ID: <542991.rc3643145184@nixpkgs.nixlore.dev>
In-Reply-To: <542991.patch.adbbf1e66e51@nixpkgs.nixlore.dev>
References: <542991@nixpkgs.nixlore.dev> <542991.patch.adbbf1e66e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542991#discussion_r3643145184
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
> @@ -877,12 +877,16 @@ rec {
> [...]
>          argsOrScript // { interpreter = "${lib.getExe pkgs.nushell} --no-config-file"; }
> -      ) name
> +      ) name "\n${script}"
>      else
> -      makeScriptWriter { interpreter = "${lib.getExe pkgs.nushell} --no-config-file"; } name argsOrScript;
> +      makeScriptWriter {
> +        interpreter = "${lib.getExe pkgs.nushell} --no-config-file";
> +      } name "\n${argsOrScript}";

Is there a neat variant of this logic where the `\n` literal exists once?
