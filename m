From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.bcrypt
Date: Fri, 23 Jan 2026 15:08:37 +0000
Message-ID: <482970.c3790678055@nixpkgs.nixlore.dev>
In-Reply-To: <482970@nixpkgs.nixlore.dev>
References: <482970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482970#issuecomment-3790678055
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused by `buildPackages.python3Packages.bcrypt` having a wrongly spliced-in (AFAIUI) python.

```
[nix-shell:~/tmp/nixpkgs/nixos-unstable]$ nix-diff --color never --line-oriented "$(nix-instantiate --attr python313Packages.bcrypt)" "$(nix-instantiate --attr pkgsCross.aarch64-multiplatform.buildPackages.python313Packages.bcrypt)"
- /nix/store/fjrb36r2h0gxcbmlli3bgh3gy3q757gy-python3.13-bcrypt-5.0.0.drv:{out}
+ /nix/store/4pd2n5w7jyk2jp4w26xbz4rpi80jaipf-python3.13-bcrypt-5.0.0.drv:{out}
• The input derivation named `python3.13-setuptools-rust-1.12.0` differs
  - /nix/store/1m97wyzbp60xwbffarh5hi71j5pkfyiq-python3.13-setuptools-rust-1.12.0.drv:{out}
  + /nix/store/q9zhpb4gn6slrzy8z67ah99h25phrrbf-python3.13-setuptools-rust-1.12.0.drv:{out}
  • The input derivation named `setuptools-rust-hook.sh` differs
    - /nix/store/yq7fcbr5r8k6k1fnbw9cgqgkw673gqpf-setuptools-rust-hook.sh.drv:{out}
    + /nix/store/6clg9bba4c6lf4laxp7bj8i6zk8g78fn-setuptools-rust-hook.sh.drv:{out}
    • The set of input derivation names do not match:
        - python3-3.13.11
        + python3-aarch64-unknown-linux-gnu-3.13.11
    • The environments do not match:
        buildPhase=''
          runHook preBuild
        
          target=$out
          if test -n "$dir"; then
              target=$out/$dir/$name
              mkdir -p $out/$dir
          fi
        
        - substitute "$src" "$target" --replace-fail @cargoBuildTarget@ x86_64-unknown-linux-gnu --replace-fail @cargoLinkerVar@ X86_64_UNKNOWN_LINUX_GNU --replace-fail @pyLibDir@ /nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13 --replace-fail @targetLinker@ /nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/cc
        
        + substitute "$src" "$target" --replace-fail @cargoBuildTarget@ x86_64-unknown-linux-gnu --replace-fail @cargoLinkerVar@ X86_64_UNKNOWN_LINUX_GNU --replace-fail @pyLibDir@ /nix/store/v8zkgmgm76scj31fhiax4mmxw7cnh5sy-python3-aarch64-unknown-linux-gnu-3.13.11/lib/python3.13 --replace-fail @targetLinker@ /nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/cc
        
          if test -n "$isExecutable"; then
              chmod +x $target
          fi
        
          runHook postBuild
    ''
  • Skipping environment comparison
• Skipping environment comparison

[nix-shell:~/tmp/nixpkgs/nixos-unstable]$ nix repl -f .
Lix 2.93.3
Type :? for help.
Loading installable ''...
Added 25867 variables.
nix-repl> pkgs.python3Packages.bcrypt == pkgs.pkgsCross.aarch64-multiplatform.buildPackages.python3Packages.bcrypt
false
```

Bisected down to:

 - 956686248551ea0f1e40495e4e642d8c8e46dfe1

Using the last release channel bump commit that worked as a comparison (c0b0e0fddf73):

```
[nix-shell:~/tmp/nixpkgs/nixos-unstable]$ nix-diff --color never --line-oriented "$(nix-instantiate --attr python313Packages.bcrypt)" "$(nix-instantiate --attr pkgsCross.aarch64-multiplatform.buildPackages.python313Packages.bcrypt)" 
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
warning: you did not specify '--add-root'; the result might be removed by the garbage collector

[nix-shell:~/tmp/nixpkgs/nixos-unstable]$ nix repl -f .
Lix 2.93.3
Type :? for help.
Loading installable ''...
Added 25629 variables.
nix-repl> pkgs.python3Packages.bcrypt == pkgs.pkgsCross.aarch64-multiplatform.buildPackages.python3Packages.bcrypt 
true
```
