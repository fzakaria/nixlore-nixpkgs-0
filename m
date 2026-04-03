From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] wip: use normal package; disable fixBinary
Date: Fri, 03 Apr 2026 10:29:54 +0000
Message-ID: <506264.patch.9ac3a212be82@nixpkgs.nixlore.dev>
In-Reply-To: <506264@nixpkgs.nixlore.dev>
References: <506264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506264/commits/9ac3a212be8212350b075e647b606e82449678ed
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/felix86.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/felix86.nix b/nixos/modules/programs/felix86.nix
index 6b3ec130fdf0..92ab34bfe321 100644
--- a/nixos/modules/programs/felix86.nix
+++ b/nixos/modules/programs/felix86.nix
@@ -33,19 +33,20 @@ in
 
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [
-      package-wrapped
+      # package-wrapped
+      cfg.package
     ];
 
     # register binfmt_misc for transparent x86/x86-64 execution
     boot.binfmt.registrations =
       let
         commonOptions = {
-          interpreter = "${package-wrapped}/bin/felix86";
+          interpreter = "${cfg.package}/bin/felix86";
 
           # https://www.kernel.org/doc/html/latest/admin-guide/binfmt-misc.html
           openBinary = true;
           matchCredentials = true;
-          fixBinary = true;
+          fixBinary = false; # cannot have fixBinary when the interpreter is invoked through a shell
         };
       in
       {
