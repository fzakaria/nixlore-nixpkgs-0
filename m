From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/51] glusterfs: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:41:36 +0000
Message-ID: <488870.patch.c71880db9ca1@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/c71880db9ca136e2bbcf94f9966ed3b9cdd08b04
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glusterfs/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gl/glusterfs/package.nix b/pkgs/by-name/gl/glusterfs/package.nix
index ebd42589a28e..b8bae4bc7c0f 100644
--- a/pkgs/by-name/gl/glusterfs/package.nix
+++ b/pkgs/by-name/gl/glusterfs/package.nix
@@ -225,15 +225,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
 
-  # Below we run Python programs. That generates .pyc/.pyo files.
-  # By default they are indeterministic because such files contain time stamps
-  # (see https://nedbatchelder.com/blog/200804/the_structure_of_pyc_files.html).
-  # So we use the same environment variables as in
-  #   https://github.com/NixOS/nixpkgs/blob/249b34aadca7038207492f29142a3456d0cecec3/pkgs/development/interpreters/python/mk-python-derivation.nix#L61
-  # to make these files deterministic.
-  # A general solution to this problem might be brought by #25707.
-  DETERMINISTIC_BUILD = 1;
-  PYTHONHASHSEED = 0;
+  env = {
+    # Below we run Python programs. That generates .pyc/.pyo files.
+    # By default they are indeterministic because such files contain time stamps
+    # (see https://nedbatchelder.com/blog/200804/the_structure_of_pyc_files.html).
+    # So we use the same environment variables as in
+    #   https://github.com/NixOS/nixpkgs/blob/249b34aadca7038207492f29142a3456d0cecec3/pkgs/development/interpreters/python/mk-python-derivation.nix#L61
+    # to make these files deterministic.
+    # A general solution to this problem might be brought by #25707.
+    DETERMINISTIC_BUILD = 1;
+    PYTHONHASHSEED = 0;
+  };
 
   installCheckPhase = ''
     # Tests that the above programs work without import errors.
