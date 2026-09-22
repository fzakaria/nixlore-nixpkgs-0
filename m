From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl.tclRequiresCheckHook: move tcl code from heredoc to a separate file
Date: Tue, 22 Sep 2026 15:02:04 +0000
Message-ID: <562547.rc4073125526@nixpkgs.nixlore.dev>
In-Reply-To: <562547.rc4053733078@nixpkgs.nixlore.dev>
References: <562547@nixpkgs.nixlore.dev> <562547.rc4053733078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562547#discussion_r4073125526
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

Looks like the issue was preexisting. This is strictly an improvement so I'll merge.
