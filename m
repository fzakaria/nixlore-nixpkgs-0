From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/ISSUE_TEMPLATE: request a minimal flake.nix
Date: Tue, 06 Oct 2026 02:14:25 +0000
Message-ID: <570710.patch.78130ba79cfb@nixpkgs.nixlore.dev>
In-Reply-To: <570710@nixpkgs.nixlore.dev>
References: <570710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570710/commits/78130ba79cfb73e6934eb1bd3df2416a600a1453
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bug reports are easier to triage when a reviewers can reproduce with a submitted flake.nix .

The feild is optional and provides instructions for how to report an issue when a flake.nix doesn't suffice. The NixOS module, darwin, build failure, and unreproducible templates are left alone.
---
 .github/ISSUE_TEMPLATE/01_bug_report.yml | 31 ++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/.github/ISSUE_TEMPLATE/01_bug_report.yml b/.github/ISSUE_TEMPLATE/01_bug_report.yml
index 216cc6516ffd..446c7a2d3f9a 100644
--- a/.github/ISSUE_TEMPLATE/01_bug_report.yml
+++ b/.github/ISSUE_TEMPLATE/01_bug_report.yml
@@ -54,6 +54,37 @@ body:
       description: "Please include a step-by-step guide for reproducing this issue. Consider writing in concise, numbered bullet points to ensure that Nixpkgs developers can retrace your steps."
     validations:
       required: true
+  - type: "textarea"
+    id: "reproducer"
+    attributes:
+      label: "Minimal reproducer"
+      description: |
+        A reproducer that another person can run is the fastest way to get this fixed.
+
+        Please paste a `flake.nix` that triggers the bug, pinned to the Nixpkgs revision you tested, and say which command triggers it.
+
+        ```nix
+        {
+          inputs.nixpkgs.url = "github:NixOS/nixpkgs/REVISION";
+
+          outputs =
+            { nixpkgs, ... }:
+            let
+              system = "x86_64-linux";
+              pkgs = nixpkgs.legacyPackages.${system};
+            in
+            {
+              packages.${system}.default = pkgs.PACKAGENAME;
+            };
+        }
+        ```
+
+        If the reproducer needs more files than `flake.nix`, link to them in **Steps to reproduce**.
+
+        If this bug cannot be reduced to a flake, leave this empty and make sure **Steps to reproduce** gives a reviewer everything they need to see it themselves.
+      render: "nix"
+    validations:
+      required: false
   - type: "textarea"
     id: "expected-behaviour"
     attributes:
