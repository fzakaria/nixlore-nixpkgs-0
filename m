From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] minimal-bootstrap: mark provenance in passthru
Date: Mon, 12 Jan 2026 12:18:43 +0000
Message-ID: <479322.patch.c0f2616f956f@nixpkgs.nixlore.dev>
In-Reply-To: <479322@nixpkgs.nixlore.dev>
References: <479322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479322/commits/c0f2616f956f737712edde0d5f19cd33ac5e3adb
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
index c4d4d0284824..ed4518807879 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
@@ -83,8 +83,14 @@ bootBash.runCommand "${pname}-${version}"
               coreutils
             ]
           );
+          passthru = (env.passthru or { }) // {
+            isFromMinBootstrap = true;
+          };
         }
-        // (removeAttrs env [ "nativeBuildInputs" ])
+        // (removeAttrs env [
+          "nativeBuildInputs"
+          "passthru"
+        ])
       );
     passthru.tests.get-version =
       result:
