From: =?utf-8?q?Andr=C3=A9_Kugland?= <kugland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neocities-deploy: init at 0.1.21
Date: Sat, 06 Dec 2025 07:11:29 +0000
Message-ID: <468347.patch.66f668b418ec@nixpkgs.nixlore.dev>
In-Reply-To: <468347@nixpkgs.nixlore.dev>
References: <468347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468347/commits/66f668b418ec22e1b077cbfc79feda516e52b0e4
X-GitHub-Login: kugland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neocities-deploy/package.nix | 25 ++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/ne/neocities-deploy/package.nix

diff --git a/pkgs/by-name/ne/neocities-deploy/package.nix b/pkgs/by-name/ne/neocities-deploy/package.nix
new file mode 100644
index 000000000000..bc52aed55e4a
--- /dev/null
+++ b/pkgs/by-name/ne/neocities-deploy/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "neocities-deploy";
+  version = "0.1.21";
+  src = fetchFromGitHub {
+    owner = "kugland";
+    repo = "neocities-deploy";
+    rev = "v${version}";
+    hash = "sha256-ZOiHFK3CrDvCNoH5LoB7EUmjF9M6syYvqthpWm9uoCE=";
+  };
+  cargoHash = "sha256-CpUC+u+3+2EdnCpOfm+sYIiVY/ftfcHZ6zH6jqdF9P8=";
+  doCheck = false; # This package's tests are impure
+  meta = with lib; {
+    description = "A command-line tool for deploying your Neocities site";
+    homepage = "https://github.com/kugland/neocities-deploy";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ kugland ];
+    mainProgram = "neocities-deploy";
+    platforms = platforms.all;
+  };
+}
