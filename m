From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wandb: disable tests failing with click 8.4
Date: Fri, 09 Oct 2026 21:55:22 +0000
Message-ID: <572266.patch.99daae4e2364@nixpkgs.nixlore.dev>
In-Reply-To: <572266@nixpkgs.nixlore.dev>
References: <572266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572266/commits/99daae4e236491c94cf53effc1bae3d6e1d22a43
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a regression in click 8.4 leads to ansi escapes not being stripped in
output. since this output is asserted on in tests, we get failures to
match strings.

i tried a great many things to fix this in a way that wasn't just
disabling tests: patching the instantiation of the click runner,
several ways of disabling color, even monkeypatching. but these four
tests ain't worth it, disabling them is Good Enough.
---
 pkgs/development/python-modules/wandb/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index 8296857bb556..19285f1d70a5 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -411,6 +411,17 @@ buildPythonPackage (finalAttrs: {
 
     # AssertionError: Not all requests have been executed
     "test_image_refs"
+
+    # cursed regression in click 8.4 leads to ansi escapes not being stripped
+    # in output. since this output is asserted on in tests, we get failures to
+    # match strings.
+    # remove when updating to click >= 3.5.0
+    # https://github.com/pallets/click/issues/3572
+    # https://github.com/wandb/wandb/blob/v0.30.0/requirements/requirements_dev.txt#L3-L4
+    "test_finds_synced_runs"
+    "test_include_unsynced"
+    "test_include_unsynced_mixed"
+    "test_reports_rmtree_errors"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # AssertionError: assert not copy2_mock.called
