From: "Robert" <robertgorak91@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tradicted-trading-journal: init at 1.0.0
Date: Sat, 06 Jun 2026 09:43:00 +0000
Message-ID: <528742.patch.87666e492e93@nixpkgs.nixlore.dev>
In-Reply-To: <528742@nixpkgs.nixlore.dev>
References: <528742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528742/commits/87666e492e93282a563ab52f0a1c954308358411
X-GitHub-Login: tradicted
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tr/tradicted-trading-journal/package.nix  | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/tr/tradicted-trading-journal/package.nix

diff --git a/pkgs/by-name/tr/tradicted-trading-journal/package.nix b/pkgs/by-name/tr/tradicted-trading-journal/package.nix
new file mode 100644
index 000000000000..7e3555ae8573
--- /dev/null
+++ b/pkgs/by-name/tr/tradicted-trading-journal/package.nix
@@ -0,0 +1,23 @@
+{ lib
+, appimageTools
+, fetchurl
+}:
+
+appimageTools.wrapType2 {
+  pname = "tradicted-trading-journal";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "https://github.com/tradicted/tradicted-journal/releases/download/v1.0.0/tradicted-trading-journal-1.0.0.AppImage";
+    hash = "sha256-OzGwDiFrC4vdX+b1BBg5RQXyNW9ejlPFpODnoYEkt0g=";
+  };
+
+  meta = {
+    description = "Free open-source desktop trading journal by Tradicted";
+    homepage = "https://www.tradicted.com";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
