From: "yunfachi" <git@ynf.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nix-secrets-activate: init at 0.6.2
Date: Fri, 20 Nov 2026 23:13:02 +0000
Message-ID: <591061.patch.9020fae5ac0f@nixpkgs.nixlore.dev>
In-Reply-To: <591061@nixpkgs.nixlore.dev>
References: <591061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591061/commits/9020fae5ac0f519ef6a21173a86b8f68b5c33019
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nix-secrets-activate/package.nix       | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-secrets-activate/package.nix

diff --git a/pkgs/by-name/ni/nix-secrets-activate/package.nix b/pkgs/by-name/ni/nix-secrets-activate/package.nix
new file mode 100644
index 000000000000..08d2edf1e56f
--- /dev/null
+++ b/pkgs/by-name/ni/nix-secrets-activate/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  makeBinaryWrapper,
+  symlinkJoin,
+  callPackage,
+  nix-secrets-activate-unwrapped,
+  # TODO: https://github.com/unnamed-systems/nix-secrets/issues/40
+  age,
+  extraPackages ? [ age ],
+}:
+let
+  wrapperArgs = lib.optionals (extraPackages != [ ]) [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath extraPackages)
+  ];
+in
+symlinkJoin {
+  pname = "nix-secrets-activate";
+  inherit (nix-secrets-activate-unwrapped) version;
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  paths = [ nix-secrets-activate-unwrapped ];
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postBuild = lib.optionalString (wrapperArgs != [ ]) ''
+    wrapProgram "$out/bin/${nix-secrets-activate-unwrapped.meta.mainProgram}" ${lib.escapeShellArgs wrapperArgs}
+  '';
+
+  passthru.unwrapped = nix-secrets-activate-unwrapped;
+
+  meta = {
+    # Manually inherit fields to keep `meta.position` pointing to this file.
+    inherit (nix-secrets-activate-unwrapped.meta)
+      description
+      homepage
+      license
+      maintainers
+      mainProgram
+      platforms
+      ;
+  };
+}
