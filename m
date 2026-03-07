From: "ximimoments" <valentinomartinezferreira456@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] katifetch: init at 13.1
Date: Sat, 07 Mar 2026 23:57:15 +0000
Message-ID: <497735.patch.1afd9e48efef@nixpkgs.nixlore.dev>
In-Reply-To: <497735@nixpkgs.nixlore.dev>
References: <497735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497735/commits/1afd9e48efef737c292310dd9d38f42b9e9ea5c4
X-GitHub-Login: ximimoments
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/katifetch/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/ka/katifetch/package.nix

diff --git a/pkgs/by-name/ka/katifetch/package.nix b/pkgs/by-name/ka/katifetch/package.nix
new file mode 100644
index 000000000000..ef82c10284af
--- /dev/null
+++ b/pkgs/by-name/ka/katifetch/package.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchzip }:
+
+stdenv.mkDerivation {
+  pname = "katifetch";
+  version = "13.1";
+
+  src = fetchzip {
+    url = "https://github.com/ximimoments/katifetch/archive/refs/tags/13.1.zip";
+    sha256 = "1y4arp28807z28k9p69qsm0afn71cbwrpx2s3a9g7bxcpqbrnkzy";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp katifetch.sh $out/bin/katifetch
+    chmod +x $out/bin/katifetch
+  '';
+
+  meta = {
+    description = "Fast and customizable Neofetch alternative written in Bash";
+    homepage = "https://github.com/ximimoments/katifetch";
+  };
+}
