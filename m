From: "Tucker Shea" <tucker@tuckershea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.celery: skip tests that check group
Date: Thu, 15 Jan 2026 10:26:51 +0000
Message-ID: <480327.patch.5399a36cbc22@nixpkgs.nixlore.dev>
In-Reply-To: <480327@nixpkgs.nixlore.dev>
References: <480327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480327/commits/5399a36cbc22b595646861701fc91db063fa168e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes builds on NixOS 25.11/unstable on aarch64-linux
and x86_64-linux. Resolves #471417.

Celery attempts to prevent running as root when
the pickle format is enabled, as pickles allow
arbitrary code execution on load. If it cannot
get information about the current user or group,
it assumes that it is running as root.
This is expected behavior.

https://github.com/celery/celery/blame/0527296acb1f1790788301d4395ba6d5ce2a9704/celery/platforms.py#L807-L814

On some machines, it cannot obtain this information
in the build sandbox, and the build fails. The two
latest 25.11 tags fail to build on two of my machines
(25.11.20250627.30e2e28 aarch64-linux and
 25.11.20250627.30e2e28 x86_64-linux)
as well as my CI:

nix build nixpkgs/c8cfcd6#python313Packages.celery --rebuild
nix build nixpkgs/c6f52eb#python313Packages.celery --rebuild

A reasonable alternative would be to set
C_FORCE_ROOT in the check environment. I choose to
instead disable the failing tests based on precedent
(previous tests that fail similarly are disabled)
and to avoid complications if a test depends on the
absence of C_FORCE_ROOT now or in the future.

(cherry picked from commit efa95b1907257053f8b7ea1a36f6ac275c4d56d3)
---
 pkgs/development/python-modules/celery/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index afd13b3844d2..3adaf93ffc57 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -118,6 +118,13 @@ buildPythonPackage rec {
     "test_stamping_headers_in_options"
     "test_stamping_with_replace"
 
+    # Celery tries to look up group ID (e.g. 30000)
+    # which does not reliably succeed in the sandbox on linux,
+    # so it throws a security error as if we were running as root.
+    # https://github.com/celery/celery/blob/0527296acb1f1790788301d4395ba6d5ce2a9704/celery/platforms.py#L807-L814
+    "test_regression_worker_startup_info"
+    "test_check_privileges"
+
     # Flaky: Unclosed temporary file handle under heavy load (as in nixpkgs-review)
     "test_check_privileges_without_c_force_root_and_no_group_entry"
   ]
