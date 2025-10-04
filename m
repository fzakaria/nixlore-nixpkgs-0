From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n2-as-ninja: init
Date: Sat, 04 Oct 2025 21:36:33 +0000
Message-ID: <448640.patch.a9255da9404e@nixpkgs.nixlore.dev>
In-Reply-To: <448640@nixpkgs.nixlore.dev>
References: <448640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448640/commits/a9255da9404efb001743e0f654193e7166fd0209
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n2/n2-as-ninja/package.nix | 32 +++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/n2/n2-as-ninja/package.nix

diff --git a/pkgs/by-name/n2/n2-as-ninja/package.nix b/pkgs/by-name/n2/n2-as-ninja/package.nix
new file mode 100644
index 000000000000..32ab52861d01
--- /dev/null
+++ b/pkgs/by-name/n2/n2-as-ninja/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  n2,
+  runCommand,
+}:
+
+let
+  mainProgram = "ninja";
+  pname = "n2-as-ninja";
+  inherit (n2) version;
+in
+runCommand "${pname}-${version}"
+  {
+    inherit pname version;
+
+    passthru.unwrapped = n2;
+
+    meta = n2.meta // {
+      inherit mainProgram;
+      description = "n2 as a drop-in replacement for ninja";
+
+      # The code that produces the wrapper is in the Nixpkgs repo, and the
+      # Nixpkgs repo is MIT Licensed.
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ sandarukasa ];
+    };
+  }
+  ''
+    mkdir -p $out/bin/
+    ln -s ${lib.getExe n2} $out/bin/${mainProgram}
+
+  ''
