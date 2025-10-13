From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freifunk-meshviewer: init at 12.6.0
Date: Mon, 13 Oct 2025 18:08:38 +0000
Message-ID: <451741.patch.69ad974f1ca5@nixpkgs.nixlore.dev>
In-Reply-To: <451741@nixpkgs.nixlore.dev>
References: <451741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451741/commits/69ad974f1ca533099f79a25d7c1c2e3e650e35bf
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../fr/freifunk-meshviewer/package.nix        | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/fr/freifunk-meshviewer/package.nix

diff --git a/pkgs/by-name/fr/freifunk-meshviewer/package.nix b/pkgs/by-name/fr/freifunk-meshviewer/package.nix
new file mode 100644
index 000000000000..7f976504e88f
--- /dev/null
+++ b/pkgs/by-name/fr/freifunk-meshviewer/package.nix
@@ -0,0 +1,35 @@
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "freifunk-meshviewer";
+
+  version = "12.6.0";
+
+  src = fetchFromGitHub {
+    owner = "freifunk";
+    repo = "meshviewer";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-h+0f6RwJip3V7XJ8q8eEov2k09wNwdHOJgR2XUZqkgw=";
+  };
+
+  npmDepsHash = "sha256-QgUEoUF2qEtplx2YaMO81g9cY7a+oXCX5dF6V54waD8=";
+
+  installPhase = ''
+    mkdir -p $out/share/freifunk-meshviewer/
+    cp -r build/* $out/share/freifunk-meshviewer/
+  '';
+
+  meta = {
+    homepage = "https://github.com/freifunk/meshviewer";
+    changelog = "https://github.com/freifunk/meshviewer/releases/tag/v${finalAttrs.version}";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      felixsinger
+    ];
+    license = lib.licenses.agpl3Only;
+  };
+})
