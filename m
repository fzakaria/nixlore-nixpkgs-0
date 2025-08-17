From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmTools: use modules output from kernel
Date: Sun, 17 Aug 2025 08:51:13 +0000
Message-ID: <434414.patch.fa340abe6d24@nixpkgs.nixlore.dev>
In-Reply-To: <434414@nixpkgs.nixlore.dev>
References: <434414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434414/commits/fa340abe6d24e489ae3ca7fab4365705a0f508b0
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index ec9782e04b51..c83df456a717 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -42,7 +42,8 @@ rec {
   qemu = buildPackages.qemu_kvm;
 
   modulesClosure = pkgs.makeModulesClosure {
-    inherit kernel rootModules;
+    kernel = lib.getOutput "modules" kernel;
+    inherit rootModules;
     firmware = kernel;
   };
 
