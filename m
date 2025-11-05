From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] komikandy: init at 0-unstable-2001-05-12
Date: Wed, 05 Nov 2025 04:24:30 +0000
Message-ID: <458716.patch.46f170a203db@nixpkgs.nixlore.dev>
In-Reply-To: <458716@nixpkgs.nixlore.dev>
References: <458716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458716/commits/46f170a203db3f9dcf7ffec6bbb117e146a6dc69
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komikandy/package.nix | 29 +++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ko/komikandy/package.nix

diff --git a/pkgs/by-name/ko/komikandy/package.nix b/pkgs/by-name/ko/komikandy/package.nix
new file mode 100644
index 000000000000..fa3ee8d69c34
--- /dev/null
+++ b/pkgs/by-name/ko/komikandy/package.nix
@@ -0,0 +1,29 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "komikandy";
+  version = "0-unstable-2001-05-12";
+
+  src = fetchzip {
+    url = "https://www.1001fonts.com/download/komikandy.zip";
+    hash = "sha256-NqpR+gM2giTHGUBYoJlO8vkzOD0ep7LzAry3nIagjLY=";
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm444 *.ttf -t $out/share/fonts/ttf
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://pedroreina.net/apostrophiclab/0122-Komikandy/komikandy.html";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ pancaek ];
+    platforms = lib.platforms.all;
+  };
+}
