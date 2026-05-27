From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glfw3: add dev output to get rid of libglvnd dev output
Date: Wed, 27 May 2026 17:23:25 +0000
Message-ID: <524937.patch.9b7ecc0f419b@nixpkgs.nixlore.dev>
In-Reply-To: <524937@nixpkgs.nixlore.dev>
References: <524937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524937/commits/9b7ecc0f419bbf49100a5388f3eab9451c599c1f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f1e4abfccd1b56d11e14dc7b3420756fc4d121d1)
---
 pkgs/by-name/gl/glfw3/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gl/glfw3/package.nix b/pkgs/by-name/gl/glfw3/package.nix
index 31eb1b0af49e..711406030b70 100644
--- a/pkgs/by-name/gl/glfw3/package.nix
+++ b/pkgs/by-name/gl/glfw3/package.nix
@@ -34,6 +34,11 @@ stdenv.mkDerivation {
   pname = "glfw${lib.optionalString withMinecraftPatch "-minecraft"}";
   inherit version;
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   src = fetchFromGitHub {
     owner = "glfw";
     repo = "GLFW";
