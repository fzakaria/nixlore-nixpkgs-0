From: =?utf-8?q?Mihai-Drosi_C=C3=A2ju?= <mcaju95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zot: Init at 2.1.10
Date: Fri, 14 Nov 2025 23:18:16 +0000
Message-ID: <461755.patch.541b9e1b4189@nixpkgs.nixlore.dev>
In-Reply-To: <461755@nixpkgs.nixlore.dev>
References: <461755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461755/commits/541b9e1b4189c7a511c9982147930907cfd7b840
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zot/package.nix | 80 +++++++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/zo/zot/package.nix

diff --git a/pkgs/by-name/zo/zot/package.nix b/pkgs/by-name/zo/zot/package.nix
new file mode 100644
index 000000000000..454be41f733a
--- /dev/null
+++ b/pkgs/by-name/zo/zot/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  stdenv,
+}:
+
+let
+  pname = "zot";
+  version = "2.1.10";
+
+  src = fetchFromGitHub {
+    owner = "project-zot";
+    repo = "zot";
+    tag = "v${version}";
+    hash = "sha256-Evf556J2j+qCI4OtFT40yi3fQiZ0ubOTcCL8vsGHKb8=";
+  };
+
+  vendorHash = "sha256-DRbq56mh58DRme8tgxglMtneosfgbM35Z2QH/z5fNhc=";
+
+  tags = [
+    "imagetrust"
+    "lint"
+    "mgmt"
+    "profile"
+    "scrub"
+    "search"
+    "sync"
+    "userprefs"
+    "events"
+  ];
+
+  zotCmds = (
+    lib.attrsets.genAttrs
+      [
+        "zb"
+        "zli"
+        "zot"
+        "zxp"
+      ]
+      (
+        cmd:
+        buildGoModule {
+          inherit
+            version
+            src
+            vendorHash
+            ;
+
+          pname = cmd;
+          subPackages = [ "cmd/${cmd}" ];
+          tags = tags ++ (lib.optionals (cmd != "zxp") [ "metrics" ]);
+          doCheck = false;
+        }
+      )
+  );
+
+in
+stdenv.mkDerivation {
+  inherit pname;
+  inherit version;
+
+  phases = [ "installPhase" ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+
+    cp ${zotCmds.zb}/bin/zb $out/bin/
+    cp ${zotCmds.zli}/bin/zli $out/bin/
+    cp ${zotCmds.zot}/bin/zot $out/bin/
+    cp ${zotCmds.zxp}/bin/zxp $out/bin/
+  '';
+
+  meta = with lib; {
+    description = "A production-ready vendor-neutral OCI image registry";
+    homepage = "https://zotregistry.dev";
+    license = licenses.asl20;
+    maintainers = [ ];
+  };
+}
