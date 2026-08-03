From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] meson: set optional-dependencies
Date: Mon, 03 Aug 2026 00:20:47 +0000
Message-ID: <548621.patch.52048f317597@nixpkgs.nixlore.dev>
In-Reply-To: <548621@nixpkgs.nixlore.dev>
References: <548621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548621/commits/52048f317597caa4a0936e22e3698da2ddc53bec
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meson/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index 978ef5872db9..a1fb24f1c0db 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -91,6 +91,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  optional-dependencies = {
+    ninja = [ python3.pkgs.ninja ];
+    progress = [ python3.pkgs.tqdm ];
+    typing = [ python3.pkgs.mypy ];
+  };
+
   nativeCheckInputs = [
     ninja
     pkg-config
