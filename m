From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: init at 1.0.3
Date: Sat, 06 Sep 2025 13:33:05 +0000
Message-ID: <440426.rc2327410413@nixpkgs.nixlore.dev>
In-Reply-To: <440426.patch.f8d0dc70c010@nixpkgs.nixlore.dev>
References: <440426@nixpkgs.nixlore.dev> <440426.patch.f8d0dc70c010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440426#discussion_r2327410413
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildInputs = [
> +    fuse
> +  ];
> +
> +  # mount: fusermount: exec: "fusermount": executable file not found in $PATH
> +  checkPhase = ''
> +    go test -skip TestExecuteCmdMountDefault ./...
> +  '';

I've seen other go based packages using the following pattern, while more verbose when skipping a single test, I think it provides more options for the future should specific tests fail on specific platforms.
```suggestion
  checkFlags =
    let
      skippedTests = [
        # mount: fusermount: exec: "fusermount": executable file not found in $PATH
        "testExecuteCmdMountDefault"
      ] ++ lib.optionals stdenv.isDarwin [
        "TestBTreeScanMemory"
        "TestBTreeScanPebble"
      ];
    in
    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
```

I'm not familiar with plakar, @qbit, maybe you could help me help you understand the seemingly macOS specific test failures :)
