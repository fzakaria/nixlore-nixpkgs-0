From: "Skye Jonke" <skye@skyejonke.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openvox: set __structuredAttrs and __strictDeps to true with an override
Date: Tue, 03 Mar 2026 18:48:35 +0000
Message-ID: <496295.patch.5778a66cc796@nixpkgs.nixlore.dev>
In-Reply-To: <496295@nixpkgs.nixlore.dev>
References: <496295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496295/commits/5778a66cc7961a5471712f9b812bcd265485150f
X-GitHub-Login: skyethepinkcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yueh-Shun Li <shamrocklee@posteo.net>
---
 pkgs/by-name/op/openvox/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openvox/package.nix b/pkgs/by-name/op/openvox/package.nix
index 503a54d8da7f..df8f579f1574 100644
--- a/pkgs/by-name/op/openvox/package.nix
+++ b/pkgs/by-name/op/openvox/package.nix
@@ -6,8 +6,7 @@
   ruby_3_4,
   testers,
 }:
-
-(bundlerApp.override { ruby = ruby_3_4; }) {
+((bundlerApp.override { ruby = ruby_3_4; }) {
   pname = "openvox";
   gemdir = ./.;
   exes = [ "puppet" ];
@@ -29,4 +28,11 @@
     mainProgram = "puppet";
     maintainers = with lib.maintainers; [ skyethepinkcat ];
   };
-}
+}).overrideAttrs
+  # Workaround `bundlerApp` not specifying `__structuredAttrs = true` and `strictDeps = true` for its result package.
+  {
+    # TODO(@ShamrockLee, @skyethepinkcat): Revert/remove after PR #539303 lands on the master branch.
+    __structuredAttrs = true;
+    # TODO(@ShamrockLee, @skyethepinkcat): Revert/remove after PR #540069 lands on the master branch.
+    strictDeps = true;
+  }
