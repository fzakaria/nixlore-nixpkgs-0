From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/82] pacemaker: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:11:23 +0000
Message-ID: <557451.patch.cd8332cd8045@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/cd8332cd8045e62ac2fad4fc9b27ce160cf1aa87
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344174583
---
 pkgs/by-name/pa/pacemaker/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pa/pacemaker/package.nix b/pkgs/by-name/pa/pacemaker/package.nix
index 7d670749fe05..ff6d8fc48a7b 100644
--- a/pkgs/by-name/pa/pacemaker/package.nix
+++ b/pkgs/by-name/pa/pacemaker/package.nix
@@ -111,6 +111,9 @@ stdenv.mkDerivation (finalAttrs: {
       "-Wno-error=strict-prototypes"
       "-Wno-error=deprecated-declarations"
     ]
+    ++ [
+      "-Wno-error=discarded-qualifiers"
+    ]
   );
 
   enableParallelBuilding = true;
