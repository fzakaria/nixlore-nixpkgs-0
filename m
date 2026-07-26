From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] minimal-bootstrap/bash: only call makeBinPath if necessary
Date: Sun, 26 Jul 2026 21:16:11 +0000
Message-ID: <546067.patch.d7b5db1a5c2a@nixpkgs.nixlore.dev>
In-Reply-To: <546067@nixpkgs.nixlore.dev>
References: <546067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546067/commits/d7b5db1a5c2a1bfcec37cff24a3e7d279cbf006c
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
index d08821320ff1..a4a6cb56b458 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
@@ -55,6 +55,7 @@ bootBash.runCommand "${pname}-${version}"
           bash
           coreutils
         ];
+        defaultBinPath = lib.makeBinPath defaultBuildInputs;
       in
       name: env: buildCommand:
       derivationWithMeta (
@@ -82,7 +83,11 @@ bootBash.runCommand "${pname}-${version}"
           passAsFile = [ "buildCommand" ];
 
           SHELL = "${bash}/bin/bash";
-          PATH = lib.makeBinPath ((env.nativeBuildInputs or [ ]) ++ defaultBuildInputs);
+          PATH =
+            if !env ? nativeBuildInputs then
+              defaultBinPath
+            else
+              lib.makeBinPath (env.nativeBuildInputs ++ defaultBuildInputs);
           passthru = (env.passthru or { }) // {
             isFromMinBootstrap = true;
           };
