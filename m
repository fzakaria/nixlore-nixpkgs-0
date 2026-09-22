From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lurk: fix license
Date: Tue, 22 Sep 2026 15:23:01 +0000
Message-ID: <565892.patch.6002c26317d2@nixpkgs.nixlore.dev>
In-Reply-To: <565892@nixpkgs.nixlore.dev>
References: <565892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565892/commits/6002c26317d2699e8b30c66beddfb7e94cceafa5
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/lu/lurk/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/lurk/package.nix b/pkgs/by-name/lu/lurk/package.nix
index b8396f564a54..9d1a56ed4e0b 100644
--- a/pkgs/by-name/lu/lurk/package.nix
+++ b/pkgs/by-name/lu/lurk/package.nix
@@ -36,7 +36,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/jakwai01/lurk/releases/tag/v${finalAttrs.version}";
     description = "Simple and pretty alternative to strace";
     homepage = "https://github.com/jakwai01/lurk";
-    license = lib.licenses.agpl3Only;
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     mainProgram = "lurk";
     maintainers = with lib.maintainers; [
       gepbird
