From: "spagy" <5479401+spagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sasm: init at version 3.15.0
Date: Fri, 02 Jan 2026 01:21:55 +0000
Message-ID: <476092.patch.a0529cf7faa5@nixpkgs.nixlore.dev>
In-Reply-To: <476092@nixpkgs.nixlore.dev>
References: <476092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476092/commits/a0529cf7faa5bb6b955288b27cb7fbda0dd33a71
X-GitHub-Login: spagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sasm/package.nix | 39 ++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/sa/sasm/package.nix

diff --git a/pkgs/by-name/sa/sasm/package.nix b/pkgs/by-name/sa/sasm/package.nix
new file mode 100644
index 000000000000..c69b1cdb3740
--- /dev/null
+++ b/pkgs/by-name/sa/sasm/package.nix
@@ -0,0 +1,39 @@
+{
+  fetchFromGitHub,
+  lib,
+  libsForQt5,
+  stdenv,
+}:
+
+stdenv.mkDerivation {
+  pname = "sasm";
+  version = "3.15.0";
+
+  src = fetchFromGitHub {
+    owner = "Dman95";
+    repo = "SASM";
+    rev = "9993afb1fd0fedfa86225e95f03de5963ecb3c5f";
+    hash = "sha256-xo65NGxSsZF7CqzR7TXOF2GOp9LiA83PvEk3hSE22Jk=";
+  };
+
+  buildInputs = [ libsForQt5.qtbase ];
+  nativeBuildInputs = [ libsForQt5.wrapQtAppsHook ];
+
+  buildPhase = ''
+    qmake  "PREFIX=${placeholder "out"}/"
+    make
+  '';
+
+  installPhase = ''
+    make install
+  '';
+
+  meta = {
+    description = "Simple crossplatform IDE for NASM, MASM, GAS, FASM assembly languages";
+    homepage = "https://dman95.github.io/SASM/english.html";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ spagy ];
+    platforms = lib.platforms.linux;
+    mainProgram = "sasm";
+  };
+}
