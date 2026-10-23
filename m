From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.tkinter-gl: build tkgl against correct version of tcl/tk
Date: Fri, 23 Oct 2026 03:41:54 +0000
Message-ID: <577646.patch.5db7abf0e86c@nixpkgs.nixlore.dev>
In-Reply-To: <577646@nixpkgs.nixlore.dev>
References: <577646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577646/commits/5db7abf0e86ce5fb82ef3031a26526cdbdb788d8
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 34ac405567a5..e8f91343bc29 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20932,7 +20932,7 @@ self: super: with self; {
 
   tkinter-gl = callPackage ../development/python-modules/tkinter-gl {
     inherit (pkgs) mesa;
-    inherit (pkgs.tclPackages) tkgl;
+    inherit (pkgs.tclPackages.override { inherit (tkinter) tcl tk; }) tkgl;
   };
 
   tld = callPackage ../development/python-modules/tld { };
