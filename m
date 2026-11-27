From: "MuslumYilmaz" <46666748+MuslumYilmaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] onpush-census: init at 0.1.0
Date: Fri, 27 Nov 2026 09:51:08 +0000
Message-ID: <594046.patch.3e4a6466bb29@nixpkgs.nixlore.dev>
In-Reply-To: <594046@nixpkgs.nixlore.dev>
References: <594046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594046/commits/3e4a6466bb292bd96ad9f23de060917e03955325
X-GitHub-Login: MuslumYilmaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/on/onpush-census/package.nix | 31 +++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/on/onpush-census/package.nix

diff --git a/pkgs/by-name/on/onpush-census/package.nix b/pkgs/by-name/on/onpush-census/package.nix
new file mode 100644
index 000000000000..4740ddfc7da2
--- /dev/null
+++ b/pkgs/by-name/on/onpush-census/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "onpush-census";
+  version = "0.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "MuslumYilmaz";
+    repo = "onpush-census";
+    rev = "11a759b1d55f6eb829b335ed18e04dc44fad42f3";
+    hash = "sha256-R2UlY/wJNSM+9xUOYXHCydnPW3W3HuNFoR0qPiPITKo=";
+  };
+
+  npmDepsHash = "sha256-kj6ZpBQ5VFa5XKagtCzkcZnN+6A5gpHRAGjGYv+bpJU=";
+
+  dontNpmBuild = true;
+
+  meta = {
+    description = "Static OnPush readiness check for Angular workspaces";
+    homepage = "https://frontendatlas.com/research/angular-onpush-readiness";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.MuslumYilmaz ];
+    mainProgram = "onpush-census";
+    platforms = lib.platforms.all;
+  };
+})
