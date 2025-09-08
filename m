From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: init at 1.0.3
Date: Mon, 08 Sep 2025 18:13:09 +0000
Message-ID: <440426.rc2330985120@nixpkgs.nixlore.dev>
In-Reply-To: <440426.rc2329237035@nixpkgs.nixlore.dev>
References: <440426@nixpkgs.nixlore.dev> <440426.rc2329237035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440426#discussion_r2330985120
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

Even different errors too:

       > vfs-btree 232c5449e4ae4ef9c2f185376e416cd74028ccf5c78b3f63f9aa499ee2e3d094 : packfile a94aefa66e7bcd3868b43eca29e36f0365eafd27e31287dadaaf517d4f146922, offset 21949, length 86
       > --- FAIL: TestExecuteCmdDiagObject (0.23s)
       >     diag_test.go:370:
       >             Error Trace:    /build/source/subcommands/diag/diag_test.go:370
       >                Error:          "object: aaeac5c4aa6e63cd062ff00cca5461502ceb0fe1492a0637e3d5a9d70d3c4660\n  type: application/octet-stream\n  chunks:\n    MAC: aaeac5c4aa6e63cd062ff00cca5461502ceb0fe1492a0637e3d5a9d70d3c4660\n" does not contain "type: text/plain; charset=utf-8"
       >                Test:           TestExecuteCmdDiagObject
       > FAIL
       > FAIL    github.com/PlakarKorp/plakar/subcommands/diag   1.682s
