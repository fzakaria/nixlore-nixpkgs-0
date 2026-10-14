From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] clickhouse-cpp: use pkgConfigCheckHook
Date: Wed, 14 Oct 2026 06:57:08 +0000
Message-ID: <573917.patch.c4410acb3ab2@nixpkgs.nixlore.dev>
In-Reply-To: <573917@nixpkgs.nixlore.dev>
References: <573917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573917/commits/c4410acb3ab201234ad6ce0244c9b9e4d52327af
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/cl/clickhouse-cpp/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/cl/clickhouse-cpp/package.nix b/pkgs/by-name/cl/clickhouse-cpp/package.nix
index 76230e9b3711..ad1add71644b 100644
--- a/pkgs/by-name/cl/clickhouse-cpp/package.nix
+++ b/pkgs/by-name/cl/clickhouse-cpp/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  pkgConfigCheckHook,
   abseil-cpp,
 }:
 
@@ -38,12 +39,19 @@ stdenv.mkDerivation (finalAttrs: {
     substituteAll ${./clickhouse-cpp.pc.in} $out/lib/pkgconfig/clickhouse-cpp.pc
   '';
 
+  nativeInstallCheckInputs = [ pkgConfigCheckHook ];
+  pkgConfigModules = [
+    "clickhouse-cpp"
+  ];
+  doInstallCheck = true;
+
   meta = {
     description = "C++ client library for ClickHouse";
     homepage = "https://github.com/clickhouse/clickhouse-cpp";
     changelog = "https://github.com/clickhouse/clickhouse-cpp/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ jlesquembre ];
+    inherit (finalAttrs) pkgConfigModules;
     mainProgram = "clickhouse-cpp";
     platforms = lib.platforms.all;
   };
