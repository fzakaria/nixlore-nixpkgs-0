From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] optee-os: remove with statement in meta
Date: Fri, 25 Jul 2025 22:22:39 +0000
Message-ID: <428461.patch.b3387422fef2@nixpkgs.nixlore.dev>
In-Reply-To: <428461@nixpkgs.nixlore.dev>
References: <428461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428461/commits/b3387422fef2770c47a82daa6291dd312ec3e9d2
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/optee-os/default.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/misc/optee-os/default.nix b/pkgs/misc/optee-os/default.nix
index 276afc909d53..d6c87d03f570 100644
--- a/pkgs/misc/optee-os/default.nix
+++ b/pkgs/misc/optee-os/default.nix
@@ -107,16 +107,14 @@ let
         outputDev = "devkit";
         outputLib = "devkit";
 
-        meta =
-
-          {
-            description = "Trusted Execution Environment for ARM";
-            homepage = "https://github.com/OP-TEE/optee_os";
-            changelog = "https://github.com/OP-TEE/optee_os/blob/${defaultVersion}/CHANGELOG.md";
-            license = lib.licenses.bsd2;
-            maintainers = [ lib.maintainers.jmbaur ];
-          }
-          // extraMeta;
+        meta = {
+          description = "Trusted Execution Environment for ARM";
+          homepage = "https://github.com/OP-TEE/optee_os";
+          changelog = "https://github.com/OP-TEE/optee_os/blob/${defaultVersion}/CHANGELOG.md";
+          license = lib.licenses.bsd2;
+          maintainers = [ lib.maintainers.jmbaur ];
+        }
+        // extraMeta;
       }
       // removeAttrs args [ "extraMeta" ]
     )
