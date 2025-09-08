From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: init at 1.0.3
Date: Mon, 08 Sep 2025 18:09:23 +0000
Message-ID: <440426.rc2330972895@nixpkgs.nixlore.dev>
In-Reply-To: <440426.rc2329237035@nixpkgs.nixlore.dev>
References: <440426@nixpkgs.nixlore.dev> <440426.rc2329237035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440426#discussion_r2330972895
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +      ]
> +      ++ lib.optionals stdenv.isDarwin [
> +        "TestBTreeScanMemory"
> +        "TestBTreeScanPebble"
> +      ];
> +    in
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
> +

error: builder for '/nix/store/51m111mxnj82444nxi40jy2kjikz21yx-plakar-1.0.3.drv' failed with exit code 1;
       last 25 log lines:
       > ok        github.com/PlakarKorp/plakar/subcommands/clone  0.179s
       > ok      github.com/PlakarKorp/plakar/subcommands/config 0.008s
       > ok      github.com/PlakarKorp/plakar/subcommands/create 0.830s
       > ok      github.com/PlakarKorp/plakar/subcommands/diag   1.492s
       > ok      github.com/PlakarKorp/plakar/subcommands/diff   0.459s
       > ok      github.com/PlakarKorp/plakar/subcommands/digest 0.493s
       > ok      github.com/PlakarKorp/plakar/subcommands/help   0.103s
       > ok      github.com/PlakarKorp/plakar/subcommands/info   0.378s
       > ok      github.com/PlakarKorp/plakar/subcommands/locate 0.351s
       > ok      github.com/PlakarKorp/plakar/subcommands/ls     0.487s
       > ok      github.com/PlakarKorp/plakar/subcommands/maintenance    0.236s
       > --- FAIL: TestExecuteCmdMountDefault (0.46s)
       >     mount_test.go:51:
       >            Error Trace:    /build/source/subcommands/mount/mount_test.go:51
       >                                                       /nix/store/g026m2zmhiah7izdmmvgsq847z2sh1h1-go-1.24.6/share/go/src/runtime/asm_amd64.s:1700
       >            Error:          Received unexpected error:
       >                             mount: fusermount: exec: "fusermount": executable file not found in $PATH
       >              Test:           TestExecuteCmdMountDefault
       >     mount_test.go:67:
       >              Error Trace:    /build/source/subcommands/mount/mount_test.go:67
       >               Error:          "" does not contain "mounted repository fs:///build/tmp_repo1359593545/repo at /build/tmp_mount_point1657009402"
       >               Test:           TestExecuteCmdMountDefault
       > FAIL
       > FAIL  github.com/PlakarKorp/plakar/subcommands/mount  0.469s
       > FAIL
       For full logs, run 'nix log /nix/store/51m111mxnj82444nxi40jy2kjikz21yx-plakar-1.0.3.drv'.
