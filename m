From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.cement: fix build
Date: Mon, 23 Mar 2026 13:36:09 +0000
Message-ID: <502644.patch.0e6cd11925fd@nixpkgs.nixlore.dev>
In-Reply-To: <502644@nixpkgs.nixlore.dev>
References: <502644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502644/commits/0e6cd11925fd95662b2606548d29a8f3c606388d
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream PR: https://github.com/datafolklabs/cement/pull/759
---
 pkgs/by-name/aw/awsebcli/package.nix               |  1 +
 pkgs/development/python-modules/cement/default.nix | 11 +++++++++++
 2 files changed, 12 insertions(+)

diff --git a/pkgs/by-name/aw/awsebcli/package.nix b/pkgs/by-name/aw/awsebcli/package.nix
index c1a5589f4571..ce900c3de6df 100644
--- a/pkgs/by-name/aw/awsebcli/package.nix
+++ b/pkgs/by-name/aw/awsebcli/package.nix
@@ -17,6 +17,7 @@ let
           inherit pname version;
           hash = "sha256-NC4n21SmYW3RiS7QuzWXoifO4z3C2FVgQm3xf8qQcFg=";
         };
+        patches = [ ];
         build-system = old.build-system or [ ] ++ (with python.pkgs; [ setuptools ]);
         doCheck = false;
       });
diff --git a/pkgs/development/python-modules/cement/default.nix b/pkgs/development/python-modules/cement/default.nix
index 460a5d87ebcb..ec8d54a2d729 100644
--- a/pkgs/development/python-modules/cement/default.nix
+++ b/pkgs/development/python-modules/cement/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   colorlog,
   fetchFromGitHub,
+  fetchpatch,
   jinja2,
   mock,
   pdm-backend,
@@ -30,6 +31,16 @@ buildPythonPackage rec {
     hash = "sha256-hZ9kKQmMomjy5nnHKQ2RWB+6vIID8XMn3qutg0wCBq8=";
   };
 
+  patches = [
+    # Upstream PR: https://github.com/datafolklabs/cement/pull/759
+    (fetchpatch {
+      name = "python-3.14.patch";
+      url = "https://github.com/datafolklabs/cement/commit/8b038170d82be7dbd283d72b9c5db3cceec7163b.patch";
+      includes = [ "tests/*" ];
+      hash = "sha256-GUHAYp2oxHo1vo1gWnOyCAaNyBBIQM1ixC1p+Yc+Fsc=";
+    })
+  ];
+
   build-system = [ pdm-backend ];
 
   optional-dependencies = {
