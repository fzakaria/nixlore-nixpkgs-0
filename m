From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreboot-utils: nvramtool fails to build on aarch64-linux
Date: Sun, 19 Apr 2026 12:40:40 +0000
Message-ID: <488459.c4275919527@nixpkgs.nixlore.dev>
In-Reply-To: <488459@nixpkgs.nixlore.dev>
References: <488459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488459#issuecomment-4275919527
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[accessors/cmos-hw-unix.c](https://github.com/coreboot/coreboot/blob/26.03/util/nvramtool/accessors/cmos-hw-unix.c#L84) only realy contains x86 implemetation(s) and falls back to a stub implementation for other platforms. The stub causes the `-Wreturn-mismatch` build failure.

Based on if `CMOS_HAL` is defined it selects what accessor to use in [cmos_lowlevel.c](https://github.com/coreboot/coreboot/blob/26.03/util/nvramtool/cmos_lowlevel.c#L15).
`CMOS_HAL` is hardcoded into `CFLAGS` in [Makefile](https://github.com/coreboot/coreboot/blob/26.03/util/nvramtool/Makefile#L14).

We could switch to the alternative accessor impementation for non-x86 platforms. This successfully builds nvramtool on aarch64-linux, but I don't know if we have someone who could actually test that. (I could currently just test on x86_64-linux.)
```diff
diff --git a/pkgs/tools/misc/coreboot-utils/default.nix b/pkgs/tools/misc/coreboot-utils/default.nix
index e1fa3c2b1b1d..e89aa144a9c9 100644
--- a/pkgs/tools/misc/coreboot-utils/default.nix
+++ b/pkgs/tools/misc/coreboot-utils/default.nix
@@ -52,11 +52,18 @@ let
 
         enableParallelBuilding = true;
 
-        postPatch = ''
-          substituteInPlace 3rdparty/vboot/Makefile --replace 'ar qc ' '$$AR qc '
-          cd ${path}
-          patchShebangs .
-        '';
+        postPatch =
+          # accessors/cmos-hw-unix.c is only implemented for x86
+          lib.optionalString (!stdenv.hostPlatform.isx86) ''
+            substituteInPlace util/nvramtool/Makefile \
+              --replace-fail "-DCMOS_HAL=1" "" \
+              --replace-fail "accessors/cmos-hw-unix.o" ""
+          ''
+          + ''
+            substituteInPlace 3rdparty/vboot/Makefile --replace 'ar qc ' '$$AR qc '
+            cd ${path}
+            patchShebangs .
+          '';
 
         makeFlags = [
           "INSTALL=install"
```

So instead I propose set nvramtool's `meta.platforms` to `["x86_64-linux" "i686-linux"]`. That way dependents like `coreboot-utils` again build for aarch64-linux.
