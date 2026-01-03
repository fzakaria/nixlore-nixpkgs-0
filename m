From: "Valyn Tyler" <git@valyntyler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qbitwebui: init at 1.4.0
Date: Sat, 03 Jan 2026 04:01:29 +0000
Message-ID: <476496.patch.60b036bb1afc@nixpkgs.nixlore.dev>
In-Reply-To: <476496@nixpkgs.nixlore.dev>
References: <476496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476496/commits/60b036bb1afccdf6e99d1e4f7941d59c93f71672
X-GitHub-Login: valyntyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbitwebui/package.nix | 35 +++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/qb/qbitwebui/package.nix

diff --git a/pkgs/by-name/qb/qbitwebui/package.nix b/pkgs/by-name/qb/qbitwebui/package.nix
new file mode 100644
index 000000000000..c9002a5583f5
--- /dev/null
+++ b/pkgs/by-name/qb/qbitwebui/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "qbitwebui";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "Maciejonos";
+    repo = "qbitwebui";
+    rev = "895ccae94cd46cb6b76b21cd336f785543fff66f";
+    hash = "sha256-/OX6RWCDvdNXRWWJ+t6Ez//7IcR0egHks7gfdAuKnLY=";
+  };
+
+  npmDepsHash = "sha256-G1Cq8iXXx8dt4l9wK4okmXWsOF1pkcKXLfvv+BxtIZ0=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/qbitwebui
+    cp -r dist $out/share/qbitwebui/public
+    echo "${finalAttrs.version}" > $out/share/qbitwebui/version.txt
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Modern frontend for qBittorrent";
+    homepage = "https://github.com/Maciejonos/qbitwebui";
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ valyntyler ];
+  };
+})
