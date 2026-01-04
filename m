From: "Felipe Pinto" <felipealexandrepinto@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gologin: init at 4.0.2
Date: Sun, 04 Jan 2026 21:03:11 +0000
Message-ID: <476954.patch.6b29aa2bf07a@nixpkgs.nixlore.dev>
In-Reply-To: <476954@nixpkgs.nixlore.dev>
References: <476954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476954/commits/6b29aa2bf07ae96e3e34f67dd7eada22bcbf8b12
X-GitHub-Login: Felipe-9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gologin/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/go/gologin/package.nix

diff --git a/pkgs/by-name/go/gologin/package.nix b/pkgs/by-name/go/gologin/package.nix
new file mode 100644
index 000000000000..7223ba5c3f75
--- /dev/null
+++ b/pkgs/by-name/go/gologin/package.nix
@@ -0,0 +1,29 @@
+{
+  appimageTools,
+  lib,
+  fetchzip,
+}:
+let
+  pname = "gologin";
+  version = "4.0.2";
+
+  srcTar = fetchzip {
+    url = "https://dl.gologin.com/gologin.tar";
+    hash = "sha256-y6DpgW9+Zhoh3M3NB39xijEaqfZxUDQ8fWUmw61owDI=";
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version;
+
+  src = "${srcTar}/GoLogin-${version}";
+
+  meta = {
+    description = "Anti-detect browser for managing multiple accounts on a single device.";
+    homepage = "https://gologin.com/";
+    mainProgram = "gologin";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ felipe-9 ];
+    platforms = lib.platforms.linux;
+  };
+}
