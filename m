From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python313Packages.granian: skip tests
Date: Wed, 13 May 2026 16:32:45 +0000
Message-ID: <519846.patch.aca82bd682f9@nixpkgs.nixlore.dev>
In-Reply-To: <519846@nixpkgs.nixlore.dev>
References: <519846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519846/commits/aca82bd682f95a5800ba4507ca0e8ddc30ddbfa0
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sucks. I hate this.

(cherry picked from commit 2b0caf2b96aa1717eb08b27a0cb3ad6df01b1660)
---
 pkgs/development/python-modules/granian/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
index 34144ff5a139..95ff37ef4433 100644
--- a/pkgs/development/python-modules/granian/default.nix
+++ b/pkgs/development/python-modules/granian/default.nix
@@ -91,6 +91,14 @@ buildPythonPackage rec {
     "test_rsgi_ws_scope"
   ];
 
+  # This is a measure of last resort. Granian tests fully lock up
+  # on shutdown in >90% of cases, which makes the whole thing
+  # impossible to build without restarting it double digits
+  # numbers of times. The issue has not been fully identified,
+  # and upstream claims it does not exist.
+  # FIXME: root cause and fix this.
+  doCheck = false;
+
   pythonImportsCheck = [ "granian" ];
 
   versionCheckProgramArg = "--version";
