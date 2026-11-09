From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sunpy: fix tests without network access
Date: Mon, 09 Nov 2026 17:19:14 +0000
Message-ID: <585591.patch.6f7f08471327@nixpkgs.nixlore.dev>
In-Reply-To: <585591@nixpkgs.nixlore.dev>
References: <585591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585591/commits/6f7f08471327fe93c7a3d60cd5269f49ed4280c0
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/development/python-modules/sunpy/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/sunpy/default.nix b/pkgs/development/python-modules/sunpy/default.nix
index 940662678bbc..5e5c62aba083 100644
--- a/pkgs/development/python-modules/sunpy/default.nix
+++ b/pkgs/development/python-modules/sunpy/default.nix
@@ -162,6 +162,11 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ finalAttrs.passthru.optional-dependencies.all;
 
+  pytestFlags = [
+    # astropy tries to download the leap-second table, which fails in the sandbox
+    "-Wignore::astropy.utils.exceptions.AstropyWarning"
+  ];
+
   disabledTests = [
     "rst" # Docs
     "test_print_params" # Needs to be online
