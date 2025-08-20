From: "Pascal Dietrich" <pascal.1.dietrich@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jocalsend: init at 1.6.1803
Date: Wed, 20 Aug 2025 22:06:06 +0000
Message-ID: <435413.patch.db6e7e8b372e@nixpkgs.nixlore.dev>
In-Reply-To: <435413@nixpkgs.nixlore.dev>
References: <435413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435413/commits/db6e7e8b372ec8d60688878619d1513ed25d88e0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ba7cd35d6dba092dcb246c7ae3657469b174cb10)
---
 pkgs/by-name/jo/jocalsend/package.nix | 39 +++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/jo/jocalsend/package.nix

diff --git a/pkgs/by-name/jo/jocalsend/package.nix b/pkgs/by-name/jo/jocalsend/package.nix
new file mode 100644
index 000000000000..5ab082ac736e
--- /dev/null
+++ b/pkgs/by-name/jo/jocalsend/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitea,
+  rustPlatform,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "jocalsend";
+  version = "1.6.1803";
+
+  src = fetchFromGitea {
+    domain = "git.kittencollective.com";
+    owner = "nebkor";
+    repo = "joecalsend";
+    tag = finalAttrs.version;
+    hash = "sha256-nrXUZb4Yi1ttEltzqKUnMLLr5cvhqCxW1iJyo1ErG0w=";
+  };
+
+  cargoHash = "sha256-0yFKJtwQikP6WRDVWgv7b9e0iUS9AdKpx6VTeNAQ4zs=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  meta = {
+    homepage = "https://git.kittencollective.com/nebkor/joecalsend";
+    description = "Rust terminal client for Localsend";
+    changelog = "https://git.kittencollective.com/nebkor/joecalsend/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [ unfreeRedistributable ];
+    maintainers = with lib.maintainers; [ Cameo007 ];
+    mainProgram = "jocalsend";
+  };
+})
