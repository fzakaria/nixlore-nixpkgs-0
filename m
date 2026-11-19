From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.firebase-admin: disable flaky test using the RNG
Date: Thu, 19 Nov 2026 19:56:19 +0000
Message-ID: <590573.patch.126b7bbf1b7c@nixpkgs.nixlore.dev>
In-Reply-To: <590573@nixpkgs.nixlore.dev>
References: <590573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590573/commits/126b7bbf1b7cfc1a3c083a599b9ce41fb84b343b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/firebase-admin/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/firebase-admin/default.nix b/pkgs/development/python-modules/firebase-admin/default.nix
index e089a99e1794..0b998b29415f 100644
--- a/pkgs/development/python-modules/firebase-admin/default.nix
+++ b/pkgs/development/python-modules/firebase-admin/default.nix
@@ -62,6 +62,9 @@ buildPythonPackage (finalAttrs: {
     # E       assert datetime.timedelta(seconds=17, microseconds=28239) <= datetime.timedelta(seconds=15)
     "test_task_options"
 
+    # Expects the RNG to be seeded by the test environment
+    "test_evaluate_less_or_equal_to_approx"
+
     # Flaky / timing sensitive
     "test_expired_cookie_with_tolerance"
     "test_expired_token_with_tolerance"
