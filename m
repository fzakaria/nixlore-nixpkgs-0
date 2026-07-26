From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] minimal-bootstrap/bash: move default build inputs to higher scope
Date: Sun, 26 Jul 2026 21:16:10 +0000
Message-ID: <546067.patch.7c81b9e5c208@nixpkgs.nixlore.dev>
In-Reply-To: <546067@nixpkgs.nixlore.dev>
References: <546067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546067/commits/7c81b9e5c2081f268af8fb2b44be1290db5cd87e
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/bash/default.nix       | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
index ed4518807879..d08821320ff1 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
@@ -50,6 +50,12 @@ bootBash.runCommand "${pname}-${version}"
     ];
 
     passthru.runCommand =
+      let
+        defaultBuildInputs = [
+          bash
+          coreutils
+        ];
+      in
       name: env: buildCommand:
       derivationWithMeta (
         {
@@ -76,13 +82,7 @@ bootBash.runCommand "${pname}-${version}"
           passAsFile = [ "buildCommand" ];
 
           SHELL = "${bash}/bin/bash";
-          PATH = lib.makeBinPath (
-            (env.nativeBuildInputs or [ ])
-            ++ [
-              bash
-              coreutils
-            ]
-          );
+          PATH = lib.makeBinPath ((env.nativeBuildInputs or [ ]) ++ defaultBuildInputs);
           passthru = (env.passthru or { }) // {
             isFromMinBootstrap = true;
           };
