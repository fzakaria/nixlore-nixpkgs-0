From: "djmaxus" <44438314+djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] mpm: init at 2026.3
Date: Thu, 02 Apr 2026 22:25:48 +0000
Message-ID: <506150.patch.66e3eefa19cf@nixpkgs.nixlore.dev>
In-Reply-To: <506150@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150/commits/66e3eefa19cf78177f1e017d95cdeb4574b35c59
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrapped `pkgs.mpm-unwrapped` for NixOS with `buildFHSEnv`
to work around dynamic linking issues.

The executable provided by MathWorks for Linux platforms
is a self-extracting binary.
It contains a ZIP of binaries and many proprietary dynamic libraries
that are not available in nixpkgs.
On NixOS, it causes dynamic linking issues.

https://nix.dev/guides/faq#how-to-run-non-nix-executables

I tried to fix it with autoPatchelfHook
on files extracted manually with binwalk,
but again, I'd have to work around both the unclear self-extracting logic
and who knows how many of their dynamic libraries.

Instead, I decided to package the binary for Linux platforms
as is but wrapped with buildFHSEnv.

https://nixos.org/manual/nixpkgs/stable/#sec-fhs-environments
---
 pkgs/by-name/mp/mpm/package.nix | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/mp/mpm/package.nix

diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
new file mode 100644
index 000000000000..d0d95864d99e
--- /dev/null
+++ b/pkgs/by-name/mp/mpm/package.nix
@@ -0,0 +1,33 @@
+{
+  mpm-unwrapped,
+  lib,
+  versionCheckHook,
+  buildFHSEnv,
+}:
+(buildFHSEnv {
+  pname = "mpm";
+  inherit (mpm-unwrapped) version;
+
+  executableName = mpm-unwrapped.meta.mainProgram;
+  runScript = lib.getExe mpm-unwrapped;
+
+  targetPkgs =
+    pkgs: with pkgs; [
+      pam
+      zlib
+    ];
+
+  meta = mpm-unwrapped.meta // {
+    # Support only Linux platforms for the wrapped binary.
+    # List not hardcoded in case other Linux/Darwin platforms become supported.
+    platforms = lib.intersectLists mpm-unwrapped.meta.platforms lib.platforms.linux;
+  };
+}).overrideAttrs # attributes which don't work as intended otherwise
+  {
+    doInstallCheck = true;
+    nativeInstallCheckInputs = [ versionCheckHook ];
+
+    # for nixpkgs-vet
+    strictDeps = true;
+    __structuredAttrs = true;
+  }
