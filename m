From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] komikahuna: init at 0-unstable-2000-10-14
Date: Wed, 05 Nov 2025 04:24:29 +0000
Message-ID: <458716.patch.dfd717fa20bd@nixpkgs.nixlore.dev>
In-Reply-To: <458716@nixpkgs.nixlore.dev>
References: <458716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458716/commits/dfd717fa20bd59dbb74d6602a04043497a0cc6f8
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komikahuna/package.nix | 29 ++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ko/komikahuna/package.nix

diff --git a/pkgs/by-name/ko/komikahuna/package.nix b/pkgs/by-name/ko/komikahuna/package.nix
new file mode 100644
index 000000000000..be5a71eba227
--- /dev/null
+++ b/pkgs/by-name/ko/komikahuna/package.nix
@@ -0,0 +1,29 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "komikahuna";
+  version = "0-unstable-2000-10-14";
+
+  src = fetchzip {
+    url = "https://www.1001fonts.com/download/komikahuna.zip";
+    hash = "sha256-TjGxQA3ZyIOyJUNP+MVkYiSDk9WDIDPy3d2ttWC1aoc=";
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
+    homepage = "https://pedroreina.net/apostrophiclab/0049-Komikahuna/komikahuna.html";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ pancaek ];
+    platforms = lib.platforms.all;
+  };
+}
