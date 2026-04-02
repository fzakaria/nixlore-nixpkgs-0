From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] verible: remove aarch64-darwin FOD hash, doesn't build for me
Date: Thu, 02 Apr 2026 19:50:11 +0000
Message-ID: <506108.patch.2f35471d7113@nixpkgs.nixlore.dev>
In-Reply-To: <506108@nixpkgs.nixlore.dev>
References: <506108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506108/commits/2f35471d7113749010259dcecbc4f7426b3e7d04
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Auto-Configuration Error: non-zero exit code: 1, command [/private/tmp/nix-build-verible-0.0.4023-deps.tar.drv-0/output/external/rules_cc~/cc/private/toolchain/generate_system_module_map.sh, "/nix/store/vnycnlns50zkb0pns9rd7vhpv3m0fxc4-zulu-ca-jdk-21.0.8/include", "/nix/store/khxmb60agycgk666ndr5dpmvn732lws4-flex-2.6.4/include", "/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/include", "/nix/store/15fc6b3pbi1rq7lpwrbyic8qzlqqkvw0-libcxx-20.1.0+apple-sdk-26.0/include", "/nix/store/k4wwcnx04jppw5zc64s88h9b6f84pkwx-compiler-rt-libc-21.1.8-dev/include", "/nix/store/3bg9vly81n5485kk4fax49qrjglnl87n-libiconv-109.100.2-dev/include", "/nix/store/7nw1h3riz3zp54kl68wixdz5h1npshr3-libresolv-91-dev/include", "/nix/store/p1gy09nkzy2jmzh2rbpm0nnmzgsnf613-libsbuf-14.1.0-dev/include", "/nix/store/rwsbw420hcq148hifv7fga6r4g0k1dw8-clang-wrapper-21.1.8/resource-root/include", "/nix/store/rcqgjj8hphkhqark1ibiwfaa7yrzniz3-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include", "/nix/store/rcqgjj8hphkhqark1ibiwfaa7yrzniz3-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks", "/nix/store/jz1ih170dg8k85vn3b0r9vbi0zv1dv79-libSystem-B/include", "/nix/store/rwsbw420hcq148hifv7fga6r4g0k1dw8-clang-wrapper-21.1.8/resource-root/share", "/nix/store/15fc6b3pbi1rq7lpwrbyic8qzlqqkvw0-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1", "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk"], stderr: (src/main/tools/process-wrapper-legacy.cc:80: "execvp(/private/tmp/nix-build-verible-0.0.4023-deps.tar.drv-0/output/external/rules_cc~/cc/private/toolchain/generate_system_module_map.sh, ...)": Operation not permitted
)
```
---
 pkgs/by-name/ve/verible/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ve/verible/package.nix b/pkgs/by-name/ve/verible/package.nix
index ad9d5105fe04..ea10144547e7 100644
--- a/pkgs/by-name/ve/verible/package.nix
+++ b/pkgs/by-name/ve/verible/package.nix
@@ -64,7 +64,6 @@ buildBazelPackage {
       {
         aarch64-linux = "sha256-gO1VBsgzDlGPPrEPM0ATJj6kpvCngwhANWbjTNMrRJQ=";
         x86_64-linux = "sha256-BW0oechYY3v+dZgST1i0U65D1vcpIcBEEH86tp/nljI=";
-        aarch64-darwin = lib.fakeHash; # "sha256-Zn22un/KaHdTEA/ucaentR7t/krmnZQk3A+jfbPVYnA=";
       }
       .${system} or (throw "No hash for system: ${system}");
   };
