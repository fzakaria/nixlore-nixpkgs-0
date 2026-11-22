From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {rust-bindgen,rustPlatform.bindgenHook}: Reuse clangCompatibleConfig & explicitAbiValue from Clang cc-wrapper
Date: Sun, 22 Nov 2026 03:15:26 +0000
Message-ID: <578047.c7073423276@nixpkgs.nixlore.dev>
In-Reply-To: <578047@nixpkgs.nixlore.dev>
References: <578047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578047#issuecomment-7073423276
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there are no objections I will merge tomorrow as I think this is very low risk. Here's the output of `nix-diff` for cross-compiled aws-lc (after some edits to make it render with patch-like formatting):
```patch
- /nix/store/ip84lg6axda89xhkgbw1ihpr8095sblw-aws-lc-aarch64-unknown-linux-gnu-5.14.0.drv:{out}
+ /nix/store/0rh1qqaxknbzj7vszb0p18w9irsafp57-aws-lc-aarch64-unknown-linux-gnu-5.14.0.drv:{out}
• The input derivation named `aws-lc-symbols` differs
- /nix/store/wq56b1gv351kgcg8ja301dxqqjxcpsaj-aws-lc-symbols.drv:{out}
+ /nix/store/px5729qdr7blyp2y7gjl6px81zsrk9p2-aws-lc-symbols.drv:{out}
  • The input derivation named `aws-lc-aarch64-unknown-linux-gnu-5.14.0` differs
- /nix/store/0k086ackpn68f43kqndpcx346hzjkzz4-aws-lc-aarch64-unknown-linux-gnu-5.14.0.drv:{out}
+ /nix/store/n8562lrnanxavyxjvk33mprynlnd6c77-aws-lc-aarch64-unknown-linux-gnu-5.14.0.drv:{out}
    • The input derivation named `rust-bindgen-0.72.1` differs
- /nix/store/nq38pzs0jf4x9yqjgzrns5wq8m85702c-rust-bindgen-0.72.1.drv:{out}
+ /nix/store/qkckz8fkdn9cq4fl2cvgx2z9li5lzjq1-rust-bindgen-0.72.1.drv:{out}
      • The input source named `wrapper.sh` differs
          ''
            #!@bash@/bin/bash
            sep='--'   # whether to add -- before new options
            cxx=0      # whether cxx was explicitly requested
            lastWasx=0 # whether the last argument passed was -x
            for e in "$@"; do
              if [[ "$e" == "--" ]]; then
                sep=
              fi;
              if [[ "$sep" == "" ]]; then
                # we look for -x c++ after -- only
                if [[ "$e" == "-x" ]]; then
                  lastWasx=1
                fi;
                if [[ $lastWasx -eq 1 && "$e" == "c++" ]]; then
                  lastWasx=0
                  cxx=1
                fi;
                if [[ "$e" == "-xc++" || "$e" == -std=c++* ]]; then
                  cxx=1
                fi;
              fi;
            done;
            cxxflags=
            if [[ $cxx -eq 1 ]]; then
              cxxflags="@cxxincludes@"
            fi;
            if [[ -n "$NIX_DEBUG" ]]; then
              set -x;
            fi;
            # shellcheck disable=SC2086
-           # targetFlag, cxxflags and NIX_CFLAGS_COMPILE should be word-split
-           exec -a "$0" @unwrapped@/bin/bindgen "$@" $sep @targetFlag@ $cxxflags @cincludes@ $NIX_CFLAGS_COMPILE
+           # targetFlags, cxxflags and NIX_CFLAGS_COMPILE should be word-split
+           exec -a "$0" @unwrapped@/bin/bindgen "$@" $sep @targetFlags@ $cxxflags @cincludes@ $NIX_CFLAGS_COMPILE
            # note that we add the flags after $@ which is incorrect. This is only for the sake
            # of simplicity.
      ''
      • The environments do not match:
          buildCommand=''
            mkdir -p $out/bin
            cincludes="$(< /nix/store/cbg61gd12crbp1ih4zs29qxzf66zf832-aarch64-unknown-linux-gnu-clang-wrapper-23.1.5/nix-support/cc-cflags) $(< /nix/store/cbg61gd12crbp1ih4zs29qxzf66zf832-aarch64-unknown-linux-gnu-clang-wrapper-23.1.5/nix-support/libc-cflags)"
            cxxincludes="$(< /nix/store/cbg61gd12crbp1ih4zs29qxzf66zf832-aarch64-unknown-linux-gnu-clang-wrapper-23.1.5/nix-support/libcxx-cxxflags)"
-            substitute /nix/store/1li1cd4igx7d6i7fgi57w50qkh1f5mmr-wrapper.sh $out/bin/bindgen \
+            substitute /nix/store/896cnpaz42ijrps9qg8nj8fmd9wshm7y-wrapper.sh $out/bin/bindgen \
              --replace-fail "@bash@" "/nix/store/f2vx9dwv62pmwpz26nsv94kq5jb7b3gp-bash-interactive-5.3p20" \
              --replace-fail "@cxxincludes@" "$cxxincludes" \
              --replace-fail "@cincludes@" "$cincludes" \
-             --replace-fail "@targetFlag@" "--target=aarch64-unknown-linux-gnu" \
+             --replace-fail "@targetFlags@" "--target=aarch64-unknown-linux-gnu" \
              --replace-fail "@unwrapped@" "/nix/store/ihl6rf0piqc90wyp1yynss7a0x64dh10-rust-bindgen-unwrapped-0.72.1"
            chmod +x $out/bin/bindgen
      ''
    • Skipping environment comparison
  • Skipping environment comparison
• Input derivations differ but have already been compared
    rust-bindgen-0.72.1
• Skipping environment comparison

```
