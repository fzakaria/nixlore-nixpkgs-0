From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awkaster: init at 0-unstable-2023-01-21
Date: Thu, 21 May 2026 09:19:28 +0000
Message-ID: <522586.patch.74f62dc7a944@nixpkgs.nixlore.dev>
In-Reply-To: <522586@nixpkgs.nixlore.dev>
References: <522586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522586/commits/74f62dc7a944c1efff58a1fae02ca442c01ec4fb
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awkaster/package.nix | 48 ++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/aw/awkaster/package.nix

diff --git a/pkgs/by-name/aw/awkaster/package.nix b/pkgs/by-name/aw/awkaster/package.nix
new file mode 100644
index 000000000000..b45113ed9915
--- /dev/null
+++ b/pkgs/by-name/aw/awkaster/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gawk,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "awkaster";
+  version = "0-unstable-2023-01-21";
+
+  src = fetchFromGitHub {
+    owner = "TheMozg";
+    repo = "awk-raycaster";
+    rev = "ac7f1b03554ca1c662ea2951cdd9f0b586075890";
+    hash = "sha256-g8jrVCQsdEASzE0HUpACQIhMslXbBpMH9Z7+rYVwEqg=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 awkaster.awk \
+                    $out/share/awkaster/awkaster.awk
+
+    makeWrapper ${gawk}/bin/gawk \
+                $out/bin/awkaster \
+                --add-flags "-f $out/share/awkaster/awkaster.awk"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Pseudo-3D raycasting shooter written completely in gawk";
+    homepage = "https://github.com/TheMozg/awk-raycaster";
+    mainProgram = "awkaster";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
