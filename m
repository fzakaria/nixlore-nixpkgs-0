From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] infcloud: init at 0.13.1
Date: Fri, 19 Jun 2026 11:49:00 +0000
Message-ID: <533272.patch.cf7957994ad4@nixpkgs.nixlore.dev>
In-Reply-To: <533272@nixpkgs.nixlore.dev>
References: <533272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533272/commits/cf7957994ad41e5619b1bee0ae94504a11fb6ab9
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/infcloud/package.nix | 31 ++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/in/infcloud/package.nix

diff --git a/pkgs/by-name/in/infcloud/package.nix b/pkgs/by-name/in/infcloud/package.nix
new file mode 100644
index 000000000000..65ca3718a310
--- /dev/null
+++ b/pkgs/by-name/in/infcloud/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+}:
+stdenv.mkDerivation {
+  version = "0.13.1";
+  pname = "infcloud";
+
+  src = fetchzip {
+    url = "https://inf-it.com/open-source/download/InfCloud_0.13.1.zip";
+    hash = "sha256-OEZV1KWYua4HCVqtUMoPr1Y7a0DiO+2Lgy4tIBnQULo=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp -r . $out/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Open source CalDAV/CardDAV web client";
+    homepage = "https://inf-it.com/open-source/clients/infcloud/";
+    license = lib.licenses.agpl3Plus;
+    maintainers = [ lib.maintainers.erictapen ];
+  };
+}
