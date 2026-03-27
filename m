From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sirit: 1.0.4 -> 1.0.5
Date: Fri, 27 Mar 2026 09:16:33 +0000
Message-ID: <503615.c4141217579@nixpkgs.nixlore.dev>
In-Reply-To: <503615@nixpkgs.nixlore.dev>
References: <503615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503615#issuecomment-4141217579
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the tag was force pushed upstream. Diff:

```diff
--- /nix/store/3sxma4fh8vnvkndpc9b5fma715xy8rmn-source/.github/workflows/build.yml      1970-01-01 03:00:01.000000000 +0300
+++ /nix/store/2pv45firbcxvybja4dlmqwljh434ijvg-source/.github/workflows/build.yml      1970-01-01 03:00:01.000000000 +0300
@@ -119,18 +119,19 @@
             toolchain:p

       - name: Configure
+        if: ${{ matrix.platform != 'ios' }}
         run: |
           cmake -S . -B build -DSIRIT_BUILD_STATIC=ON -G Ninja -DCMAKE_OSX_ARCHITECTURES="arm64;x86_64" -DCMAKE_BUILD_TYPE=Release

       - name: Configure (iOS)
-        if: ${{ matrix.ios_target }}
+        if: ${{ matrix.platform == 'ios' }}
         run: |
           cmake -S . -B build -DSIRIT_BUILD_STATIC=ON -G Ninja -DCMAKE_BUILD_TYPE=Release \
-              -DCMAKE_C_COMPILER="$(xcrun --sdk ${{ matrix.ios_target }} --find clang)" -DCMAKE_CXX_COMPILER="$(xcrun --sdk ${{ matrix.ios_target }} --find clang++)"
+              -DCMAKE_SYSTEM_NAME=iOS -DCMAKE_OSX_SYSROOT=${{ matrix.ios_target }} -DCMAKE_OSX_DEPLOYMENT_TARGET=16.0

       - name: Build
         run: |
-          cmake --build build -j$(nproc)
+          cmake --build build -j$(nproc) --config Release

       - name: Package
         run: |
```
