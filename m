From: "Mix" <32300164+mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plumbum: fix build on Darwin
Date: Wed, 12 Aug 2026 13:29:56 +0000
Message-ID: <551884.patch.0cf77544b939@nixpkgs.nixlore.dev>
In-Reply-To: <551884@nixpkgs.nixlore.dev>
References: <551884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551884/commits/0cf77544b9394ed19f04f8675a6f804ec84dc676
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin ps can leave the STAT column empty when it lacks the process-information entitlement. Plumbum treated the command as STAT, causing pgrep to return no Python processes and test_pgrep to fail.

Apply the upstream parser fix, which uses ps column positions and preserves an empty STAT field.

https://github.com/tomerfiliba/plumbum/commit/217a22f361ea590c77da5f73d1387fe8a57fd742
---
 pkgs/development/python-modules/plumbum/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/plumbum/default.nix b/pkgs/development/python-modules/plumbum/default.nix
index 137a7a66dd59..fdf6d39e90a2 100644
--- a/pkgs/development/python-modules/plumbum/default.nix
+++ b/pkgs/development/python-modules/plumbum/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   hatch-vcs,
   hatchling,
   mount,
@@ -29,6 +30,14 @@ buildPythonPackage rec {
     hash = "sha256-i99HpT/QuF9JwX92IwwOqpEVUc/1k39E7N9v9TZ4Qvg=";
   };
 
+  patches = [
+    # Fix parsing processes with an empty STAT field on Darwin
+    (fetchpatch {
+      url = "https://github.com/tomerfiliba/plumbum/commit/217a22f361ea590c77da5f73d1387fe8a57fd742.patch";
+      hash = "sha256-Cp01aeTkJS5wy6ZZs95suzKV/HKziy1YIQtk4jYT2Gg=";
+    })
+  ];
+
   build-system = [
     hatchling
     hatch-vcs
