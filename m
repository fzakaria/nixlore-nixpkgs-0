From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vllm: mark insecure
Date: Thu, 28 May 2026 09:13:46 +0000
Message-ID: <525145.patch.67b1d435f324@nixpkgs.nixlore.dev>
In-Reply-To: <525145@nixpkgs.nixlore.dev>
References: <525145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525145/commits/67b1d435f324270ea9f6022234086c23dc47e953
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1d8573f85ce60fcbd715f66d63b8f1a95ca8ebd2)
---
 pkgs/development/python-modules/vllm/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index fb030ed2665b..e248fc4806df 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -536,5 +536,10 @@ buildPythonPackage rec {
       # find_isa
       "x86_64-darwin"
     ];
+    knownVulnerabilities = [
+      "CVE-2026-27893"
+      "CVE-2026-44222"
+      "CVE-2026-44223"
+    ];
   };
 }
