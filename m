From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: init at 9.0.1
Date: Wed, 11 Feb 2026 18:53:58 +0000
Message-ID: <476183.c3886297446@nixpkgs.nixlore.dev>
In-Reply-To: <476183@nixpkgs.nixlore.dev>
References: <476183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476183#issuecomment-3886297446
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe /usr/bin/env shebang needs to be patched in `external/rules_cc+/cc/private/toolchain/generate_system_module_map.sh` to get sandbox builds going. But even without sandbox on aarch64-darwin I'm getting errors
```
ERROR: /private/tmp/nix-build-bazel-9.0.0.drv-3/bazel_Dc2Macz0/out/external/apple_support+/crosstool/BUILD:25:20: Executing apple_genrule @@apple_support+//crosstool:exec_wrapped_clang_pp.target_config [for tool] failed: (Exit 1): bash failed: error executing Genrule command (from apple_genrule rule target @@apple_support+//crosstool:exec_wrapped_clang_pp.target_config) 
  (cd /private/tmp/nix-build-bazel-9.0.0.drv-3/bazel_Dc2Macz0/out/execroot/_main && \
  exec env - \
    APPLE_SDK_PLATFORM=MacOSX \
    APPLE_SDK_VERSION_OVERRIDE=14.0 \
    PATH=/nix/store/ngqf98amj0hv0jhzhz540p03wxjj0chj-bash-interactive-5.3p9/bin:/nix/store/hf6y9njhfwvigr25kzrwmsvmv6jpni5n-coreutils-9.9/bin:/nix/store/wpms1f3gzb5jvypf7k46frsyawc4yan3-diffutils-3.12/bin:/nix/store/6zysjbixkd5g1r83qpin7m7lwq4581jx-file-5.45/bin:/nix/store/5v87jn1n1a622ccfk0pag63fw0bz232z-findutils-4.10.0/bin:/nix/store/78jn4adsl7zf2padciq7bfq15qykn5wf-gawk-5.3.2/bin:/nix/store/vh7z511kn1g6c4j4rrj2fgxnjsbny5mw-gnugrep-3.12/bin:/nix/store/n875lw9h2diwgj639l3nykpj7whr9xdn-patch-2.8/bin:/nix/store/bdhywjmavg1hw3515cxsh8vxx8p42ixw-gnused-4.9/bin:/nix/store/4jhz97mvip61gn146avpanb60glazgz4-gnutar-1.35/bin:/nix/store/ksdh2066yggs7221alr2j1hlpy3b53jq-gzip-1.14/bin:/nix/store/fnijf7n96icbl01aiqq4i4mdacqycsnl-unzip-6.0/bin:/nix/store/dsh7gl5n84y4wsm4pqdvzpsdvdrv2x72-which-2.23/bin:/nix/store/i395rhgrviqv2rapd3gpvmr2wc49nd2m-zip-3.0/bin \
  /bin/bash -c '
env -i   DEVELOPER_DIR="${DEVELOPER_DIR:-}"   xcrun     --sdk macosx     clang     -mmacosx-version-min=10.15     -std=c++17     -lc++     -arch arm64     -arch x86_64     -O3     -o bazel-out/default_host_platform-opt-exec/bin/external/apple_support+/crosstool/wrapped_clang_pp     external/apple_support+/crosstool/wrapped_clang.cc
')
# Configuration: a4c10a1976f9122ea4c825a9794382f515a5f6b7991195eaa49deed478a797ac
# Execution platform: //:default_host_platform
external/apple_support+/crosstool/wrapped_clang.cc:32:10: fatal error: 'array' file not found
   32 | #include <array>
      |          ^~~~~~~
```
I think it means system xcrun is invoked instead of nixpkgs version
