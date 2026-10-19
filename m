From: "tkpmonke" <boykisser@sillyboy.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nuklear: init at 4.13.3 Nuklear is a cool UI library that I personally really like, and it'd be nice to have in the repos. Version Notes https://github.com/Immediate-Mode-UI/Nuklear/releases/tag/v4.13.3
Date: Mon, 19 Oct 2026 01:32:13 +0000
Message-ID: <575813.patch.79727d12486b@nixpkgs.nixlore.dev>
In-Reply-To: <575813@nixpkgs.nixlore.dev>
References: <575813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575813/commits/79727d12486b09379745a72a860875d3327d239d
X-GitHub-Login: tkpmonke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nuklear/package.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/nu/nuklear/package.nix

diff --git a/pkgs/by-name/nu/nuklear/package.nix b/pkgs/by-name/nu/nuklear/package.nix
new file mode 100644
index 000000000000..87c694b0bfd0
--- /dev/null
+++ b/pkgs/by-name/nu/nuklear/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "nuklear";
+  version = "4.13.3";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Immediate-Mode-UI";
+    repo = "Nuklear";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6mT8bV39UCnUoTH6lsuwIgFmuakxA9+vCNxlcU+5jbU=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm 644 nuklear.h -t $out/include
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Single-header ANSI C immediate mode cross-platform GUI library";
+    homepage = "https://immediate-mode-ui.github.io/Nuklear";
+    license = with lib.licenses; [
+      mit # OR
+      publicDomain
+    ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      tkpmonke
+    ];
+  };
+})
