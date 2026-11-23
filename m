From: "eveeifyeve" <open-source@eveeifyeve.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] runtimeShellPackage: make rubash default for windows systems
Date: Mon, 23 Nov 2026 22:22:33 +0000
Message-ID: <592305.patch.765c9b6667fc@nixpkgs.nixlore.dev>
In-Reply-To: <592305@nixpkgs.nixlore.dev>
References: <592305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592305/commits/765c9b6667fc37ca197217c14458d5c529ca4b2d
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c9cc117a231..9f6a8f29470d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2736,7 +2736,7 @@ with pkgs;
   ### SHELLS
 
   runtimeShell = "${runtimeShellPackage}${runtimeShellPackage.shellPath}";
-  runtimeShellPackage = bashNonInteractive;
+  runtimeShellPackage = if stdenv.hostPlatform.isWindows then pkgs.rubash else bashNonInteractive;
 
   bash = callPackage ../shells/bash/5.nix { };
   bashNonInteractive = lowPrio (
