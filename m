From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl.tclRequiresCheckHook: move tcl code from heredoc to a separate file
Date: Sun, 27 Sep 2026 07:56:29 +0000
Message-ID: <562547.rc4114569249@nixpkgs.nixlore.dev>
In-Reply-To: <562547.rc4053733078@nixpkgs.nixlore.dev>
References: <562547@nixpkgs.nixlore.dev> <562547.rc4053733078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562547#discussion_r4114569249
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/tcl-requires-check-hook.sh b/pkgs/development/interpreters/tcl/tcl-requires-check-hook.sh
> @@ -6,27 +6,8 @@ tclRequiresCheckPhase () {
> [...]
> -          } else {
> -            set packages_to_check $env(tclRequiresCheck)
> -          }
> -          puts "Check whether the following packages can be required: $packages_to_check"
> -          exit [catch {foreach pkg $packages_to_check {package require $pkg}}]
> -EOF
> +        # FIXME: For some reason the output gets swallowed unless we pipe it through cat‽
> +        tclsh @tcl_hook@ 2>&1 | cat

This was a nix bug, fixed in https://github.com/NixOS/nix/pull/16070 (not yet released at the moment)
