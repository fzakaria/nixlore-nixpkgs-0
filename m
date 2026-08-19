From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazer84: init at 1.00
Date: Wed, 19 Aug 2026 10:36:59 +0000
Message-ID: <554244.patch.594d8e057f1b@nixpkgs.nixlore.dev>
In-Reply-To: <554244@nixpkgs.nixlore.dev>
References: <554244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554244/commits/594d8e057f1b248f0bf2ed4eeab62aa567f2d7ec
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazer84/package.nix | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/la/lazer84/package.nix

diff --git a/pkgs/by-name/la/lazer84/package.nix b/pkgs/by-name/la/lazer84/package.nix
new file mode 100644
index 000000000000..b6b4c8b043f4
--- /dev/null
+++ b/pkgs/by-name/la/lazer84/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+
+  unrar-free,
+  installFonts,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "lazer84";
+  version = "1.00";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://web.archive.org/web/20260816055921/https://lazervisuals.com/downloads/lazer84.rar";
+    hash = "sha256-K0rcBuIYsY2PODdBoDmCY0cwBOjtzS1XGO69dVOTi6E=";
+  };
+
+  nativeBuildInputs = [
+    unrar-free
+    installFonts
+  ];
+
+  meta = {
+    description = "Retro 80s style brush font";
+    homepage = "https://lazervisuals.com/lazer-84.html";
+    license = lib.licenses.ofl;
+    maintainers = [ lib.maintainers.ryand56 ];
+  };
+}
