From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goimapnotify: 2.5.4 -> 2.5.5
Date: Sat, 09 May 2026 18:32:54 +0000
Message-ID: <518464.patch.03962f8d79c0@nixpkgs.nixlore.dev>
In-Reply-To: <518464@nixpkgs.nixlore.dev>
References: <518464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518464/commits/03962f8d79c0c689f445763e6efdc049f5210904
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goimapnotify/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/goimapnotify/package.nix b/pkgs/by-name/go/goimapnotify/package.nix
index 74691cb85186..7a467144d0d7 100644
--- a/pkgs/by-name/go/goimapnotify/package.nix
+++ b/pkgs/by-name/go/goimapnotify/package.nix
@@ -7,20 +7,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "goimapnotify";
-  version = "2.5.4";
+  version = "2.5.5";
 
   src = fetchFromGitLab {
     owner = "shackra";
     repo = "goimapnotify";
     tag = finalAttrs.version;
-    hash = "sha256-6hsepgXdG+BSSKTVics2459qUxYPIHKNqm2yq8UJXks=";
+    hash = "sha256-kPyL6sObr1WvCjjGJZk2Rk4YsY4rH836OzXP/MEgpL0=";
   };
 
   vendorHash = "sha256-5cZzaCoOR1R7iST0q3GaJbYIbKKEigeWqhp87maOL04=";
 
   postPatch = ''
-    for f in command.go command_test.go; do
-      substituteInPlace $f --replace '"sh"' '"${runtimeShell}"'
+    for f in internal/util/command.go internal/util/command_test.go; do
+      substituteInPlace $f --replace-fail '"sh"' '"${runtimeShell}"'
     done
   '';
 
