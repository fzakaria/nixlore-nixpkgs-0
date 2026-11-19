From: "Louis Opter" <louis@opter.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coredns: apply upstream flaky test patch
Date: Thu, 19 Nov 2026 07:13:48 +0000
Message-ID: <590259.patch.781fa9ed51d5@nixpkgs.nixlore.dev>
In-Reply-To: <590259@nixpkgs.nixlore.dev>
References: <590259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590259/commits/781fa9ed51d523f1966b846b574a1f8c8cb26c49
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: #498770 (other issue has been fixed in [coredns#8206]).

[coredns#8206]: https://github.com/coredns/coredns/pull/8206

Supersedes: #585109

ZHF: #584347
---
 pkgs/by-name/co/coredns/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index 85beb3691f99..67f854382959 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
+  fetchpatch,
   installShellFiles,
   nixosTests,
   externalPlugins ? [ ],
@@ -23,6 +24,16 @@ buildGoModule (finalAttrs: {
     hash = "sha256-/r0OBNg7VlsUZkojyGT1lwca3E1ZQZ5IroVwV8y4iME=";
   };
 
+  patches = [
+    # https://github.com/coredns/coredns/pull/8769
+    # Merged upstream, remove when updating to the release after 1.15.0.
+    (fetchpatch {
+      name = "fix-racy-port-allocation-in-view-test.patch";
+      url = "https://github.com/coredns/coredns/commit/d6cd28412bcb2783e84e28c7dab4596769874ca4.patch";
+      hash = "sha256-ZvFZu3Fl3dwbX4ZVv0zz7/L5/0Sh7vHE/OcwyUPm3q4=";
+    })
+  ];
+
   inherit vendorHash;
 
   nativeBuildInputs = [ installShellFiles ];
