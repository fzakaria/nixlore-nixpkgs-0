From: "abus-sh" <abus-sh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailspin: 6.1.0 -> 7.0.0
Date: Tue, 29 Sep 2026 19:10:14 +0000
Message-ID: <564448.rc4137309165@nixpkgs.nixlore.dev>
In-Reply-To: <564448.patch.04c6d45ed927@nixpkgs.nixlore.dev>
References: <564448@nixpkgs.nixlore.dev> <564448.patch.04c6d45ed927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564448#discussion_r4137309165
X-GitHub-Login: abus-sh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailspin/package.nix b/pkgs/by-name/ta/tailspin/package.nix
> @@ -2,28 +2,25 @@
> [...]
> -  cargoHash = "sha256-C3OORW5aeDrRDTlfvRNW3RLE0p8wFs1qbIKl/XpzThs=";
> +  cargoHash = "sha256-kcd6rBoonoCKuybVIVtZqt+njHFhVDTjTyF2UURuOSI=";
>  
> -  postPatch = ''
> -    substituteInPlace tests/utils.rs --replace-fail \
> -      'target/debug' "target/${stdenv.hostPlatform.rust.rustcTargetSpec}/$cargoCheckType"
> -  '';
> +  nativeCheckInputs = [ procps ];

Four of the new e2e tests fail on macOS because pgrep isn't provided by procps on that OS. I think the easiest thing to do is skip just those tests on macOS. The program itself works just fine. Ex:
```
checkFlags = if stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isCygwin then [] else [
    # Requires pgrep, which is not provided by procps on non-Linux systems
    "--skip=failing_pager_spawn_kills_the_exec_child"

    # Requires pgrep, which is not provided by procps on non-Linux systems
    "--skip=pager_killed_by_ctrl_c_is_a_quiet_quit"

    # Requires pgrep, which is not provided by procps on non-Linux systems
    "--skip=quitting_the_pager_kills_the_exec_child"

    # Requires pgrep, which is not provided by procps on non-Linux systems
    "--skip=stream_error_while_paging_kills_the_pager"
  ];
```
