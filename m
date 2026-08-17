From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] minimp3: init at 0-unstable-2026-03-12
Date: Mon, 17 Aug 2026 05:12:23 +0000
Message-ID: <553525.patch.2c7448641a4b@nixpkgs.nixlore.dev>
In-Reply-To: <553525@nixpkgs.nixlore.dev>
References: <553525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553525/commits/2c7448641a4ba3942bc4d01639a3f73452d89667
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ced209c57f549eb653a1bd501d82543d30938e2a)
---
 pkgs/by-name/mi/minimp3/package.nix | 41 +++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/mi/minimp3/package.nix

diff --git a/pkgs/by-name/mi/minimp3/package.nix b/pkgs/by-name/mi/minimp3/package.nix
new file mode 100644
index 000000000000..6e037c0400ff
--- /dev/null
+++ b/pkgs/by-name/mi/minimp3/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "minimp3";
+  version = "0-unstable-2026-03-12";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "lieff";
+    repo = "minimp3";
+    rev = "7b590fdcfa5a79c033e76eacc05d0c3e4c79f536";
+    hash = "sha256-ZDYPan9f3Nx+JQpY44NmF9RkOa+MV7V0rOiPJ4pKyU0=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/include
+    install -Dm644 minimp3*.h -t $out/include
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Minimalistic MP3 decoder single header library";
+    homepage = "https://github.com/lieff/minimp3";
+    license = lib.licenses.cc0;
+    maintainers = [ lib.maintainers.ryand56 ];
+    platforms = lib.intersectLists lib.platforms.linux (
+      lib.platforms.x86 ++ lib.platforms.x86_64 ++ lib.platforms.aarch64
+    );
+  };
+})
