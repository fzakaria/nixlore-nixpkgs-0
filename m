From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gdb: remove needless assert
Date: Fri, 12 Dec 2025 13:56:21 +0000
Message-ID: <470156.patch.0a4634fce60e@nixpkgs.nixlore.dev>
In-Reply-To: <470156@nixpkgs.nixlore.dev>
References: <470156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470156/commits/0a4634fce60e989ec857ed30c9e0f97ccab98a51
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3 is always available in scope
---
 pkgs/development/tools/misc/gdb/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
index 9ca6edd26495..82d33bfbc4ce 100644
--- a/pkgs/development/tools/misc/gdb/default.nix
+++ b/pkgs/development/tools/misc/gdb/default.nix
@@ -26,7 +26,7 @@
   libiconv,
 
   pythonSupport ? stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isCygwin,
-  python3 ? null,
+  python3,
   enableDebuginfod ? lib.meta.availableOn stdenv.hostPlatform elfutils,
   elfutils,
   guile ? null,
@@ -49,8 +49,6 @@ let
   ) "${stdenv.targetPlatform.config}-";
 in
 
-assert pythonSupport -> python3 != null;
-
 stdenv.mkDerivation rec {
   pname = targetPrefix + basename + lib.optionalString hostCpuOnly "-host-cpu-only";
   version = "17.1";
