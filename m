From: "Michael-C-Buckley" <Michael-C-Buckley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/dms-greeter:_added_mango_and_miracle-wm_a?= =?utf-8?q?s_supported_compositor=E2=80=A6?=
Date: Fri, 08 May 2026 10:16:11 +0000
Message-ID: <517703.rc3207989749@nixpkgs.nixlore.dev>
In-Reply-To: <517703.rc3206060995@nixpkgs.nixlore.dev>
References: <517703@nixpkgs.nixlore.dev> <517703.rc3206060995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517703#discussion_r3207989749
X-GitHub-Login: Michael-C-Buckley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/dms-greeter.nix b/nixos/modules/services/display-managers/dms-greeter.nix
> @@ -41,7 +35,8 @@ let
>            "--cache-dir"
>            cacheDir
>            "--command"
> -          cfg.compositor.name
> +          lib.getExe

That one was the most interesting part and was needed to make it work actually, originally derivations produced this:
```bash
❯ cat /nix/store/c10ccz30875qn5lsmswpwab071zwqqcx-dms-greeter-start/bin/dms-greeter-start
#!/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash
export PATH=$PATH:/nix/store/rchhgwmbfv3p41sayv54l9f6s18hz7vj-quickshell-0.3.0/bin:/nix/store/rf0ahcdzqh11a8km385i5902ri67pixs-mango-nightly/bin
sh /nix/store/g7nh9rwi43wk9qq1h0dzqr8xdmch3nvy-dms-shell-1.4.6/share/quickshell/dms/Modules/Greetd/assets/dms-greeter --cache-dir /var/lib/dms-greeter --command mango -p /nix/store/g7nh9rwi43wk9qq1h0dzqr8xdmch3nvy-dms-shell-1.4.6/share/quickshell/dms
```
Where the path modification had `${compositor}/bin/sh` injected, which was utterly useless.  Swapping to the full path instead got it working on all compositors for me.

Though, I didn't realize their handler had specifics going on.  I'll instead fix the proper path injections in a little bit today.
