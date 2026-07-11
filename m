From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xla: require big-parallel feature
Date: Sat, 11 Jul 2026 23:56:34 +0000
Message-ID: <540907.patch.1e06f941dd01@nixpkgs.nixlore.dev>
In-Reply-To: <540907@nixpkgs.nixlore.dev>
References: <540907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540907/commits/1e06f941dd0157b7f5554c65bf963f4075975f39
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 68k objects to compile this build clogs small build slots for far
too long.
---
 pkgs/by-name/xl/xla/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/xl/xla/package.nix b/pkgs/by-name/xl/xla/package.nix
index 597a12a23400..af2dbedb57c7 100644
--- a/pkgs/by-name/xl/xla/package.nix
+++ b/pkgs/by-name/xl/xla/package.nix
@@ -235,6 +235,9 @@ in
       runHook postInstall
     '';
   };
+
+  requiredSystemFeatures = [ "big-parallel" ];
+
   meta = {
     description = "Machine learning compiler for GPUs, CPUs, and ML accelerators";
     homepage = "https://github.com/openxla/xla";
