From: "ritascarlet" <sashasafonov080@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arashi: init at unstable-2025-08-14
Date: Thu, 14 Aug 2025 13:49:17 +0000
Message-ID: <433675.patch.ce3fd0217d10@nixpkgs.nixlore.dev>
In-Reply-To: <433675@nixpkgs.nixlore.dev>
References: <433675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433675/commits/ce3fd0217d107c11475d3a0acdc8c4c68934c3fd
X-GitHub-Login: alexrosette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/arashi-icon-theme/default.nix | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/data/icons/arashi-icon-theme/default.nix

diff --git a/pkgs/data/icons/arashi-icon-theme/default.nix b/pkgs/data/icons/arashi-icon-theme/default.nix
new file mode 100644
index 000000000000..261ed73d8549
--- /dev/null
+++ b/pkgs/data/icons/arashi-icon-theme/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "arashi-icon-theme";
+  version = "unstable-2025-08-14";
+
+  src = fetchFromGitHub {
+    owner = "0hStormy";
+    repo = "Arashi";
+    rev = "main";
+    sha256 = "sha256-MyhaSZD9HJL/FCXiMCMhpG7izhOcHZDf0zAGAyw8o7U=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/icons
+    cp -r . $out/share/icons/Arashi
+
+    runHook postInstall
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Arashi icon theme";
+    homepage = "https://github.com/0hStormy/Arashi";
+    license = licenses.gpl3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ ritascarlet ];
+  };
+}
