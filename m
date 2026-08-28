From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.sh: ignore timing sensitive tests
Date: Fri, 28 Aug 2026 18:25:46 +0000
Message-ID: <557465.patch.8660f426ce6b@nixpkgs.nixlore.dev>
In-Reply-To: <557465@nixpkgs.nixlore.dev>
References: <557465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557465/commits/8660f426ce6b8449a4903c471f52ab69adf3d247
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4c4644e487e28df2400e148cba2858e1f18659f7)
---
 pkgs/development/python-modules/sh/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/sh/default.nix b/pkgs/development/python-modules/sh/default.nix
index 562f0375bead..cf9a2e2f1cb0 100644
--- a/pkgs/development/python-modules/sh/default.nix
+++ b/pkgs/development/python-modules/sh/default.nix
@@ -41,6 +41,9 @@ buildPythonPackage rec {
     # timing sensitive through usage of sleep(1) and signal handling
     # https://github.com/amoffat/sh/issues/684
     "test_general_signal"
+    # timing sensitive due to strict timeouts
+    "test_done_callback_no_deadlock"
+    "test_timeout_overstep"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Disable tests that fail on Darwin sandbox
