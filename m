From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gradia: add `passthru.updateScript`
Date: Thu, 21 Aug 2025 13:56:44 +0000
Message-ID: <435580.patch.2c8fe097951f@nixpkgs.nixlore.dev>
In-Reply-To: <435580@nixpkgs.nixlore.dev>
References: <435580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435580/commits/2c8fe097951f419b0d7e54e2192efa90c00e543e
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2e90eacdc5ce4ca3a3fa43201ee24f0602919176)
---
 pkgs/by-name/gr/gradia/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gr/gradia/package.nix b/pkgs/by-name/gr/gradia/package.nix
index a47395725163..e4dfd6d62209 100644
--- a/pkgs/by-name/gr/gradia/package.nix
+++ b/pkgs/by-name/gr/gradia/package.nix
@@ -17,6 +17,7 @@
   webp-pixbuf-loader,
   libsoup_3,
   bash,
+  nix-update-script,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "gradia";
@@ -69,6 +70,8 @@ python3Packages.buildPythonApplication rec {
 
   makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Make your screenshots ready for the world";
     homepage = "https://github.com/AlexanderVanhee/Gradia";
