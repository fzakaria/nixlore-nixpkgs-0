From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] redumper: add update script
Date: Sun, 31 May 2026 03:56:01 +0000
Message-ID: <526210.patch.e2d2948cf4d8@nixpkgs.nixlore.dev>
In-Reply-To: <526210@nixpkgs.nixlore.dev>
References: <526210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526210/commits/e2d2948cf4d86c4be61960a3124e39feadcec623
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redumper/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
index 4431f6f0ba5f..fe41084214c9 100644
--- a/pkgs/by-name/re/redumper/package.nix
+++ b/pkgs/by-name/re/redumper/package.nix
@@ -4,6 +4,7 @@
   cmake,
   ninja,
   llvmPackages,
+  nix-update-script,
 }:
 
 # redumper is using C++ modules, this requires latest C++20 compiler and build tools
@@ -37,6 +38,13 @@ llvmPackages.libcxxStdenv.mkDerivation (finalAttrs: {
     "-DREDUMPER_VERSION_BUILD=${finalAttrs.version}"
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "b(.*)"
+    ];
+  };
+
   meta = {
     homepage = "https://github.com/superg/redumper";
     description = "Low level CD dumper utility";
