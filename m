From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xla: require big-parallel feature
Date: Fri, 17 Jul 2026 20:10:16 +0000
Message-ID: <543043.patch.bccb92a3da09@nixpkgs.nixlore.dev>
In-Reply-To: <543043@nixpkgs.nixlore.dev>
References: <543043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543043/commits/bccb92a3da0970949555e40f37d30e6879278f63
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 68k objects to compile this build clogs small build slots for far
too long.

(cherry picked from commit 1e06f941dd0157b7f5554c65bf963f4075975f39)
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
