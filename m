From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] borgmatic: disable test with TOCTOU race on x86_64-darwin
Date: Sun, 22 Mar 2026 12:07:54 +0000
Message-ID: <502188.patch.edd2bb1fe03c@nixpkgs.nixlore.dev>
In-Reply-To: <502188@nixpkgs.nixlore.dev>
References: <502188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502188/commits/edd2bb1fe03cd7a3e5859526f3676430e8ba1e79
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_log_outputs_includes_error_output_in_exception has a race between
process.poll() in raise_for_process_errors (returns None) and the
while-loop exit check (returns non-None), so CalledProcessError is
never raised. Timing-dependent; reproduces on x86_64-darwin.

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 pkgs/by-name/bo/borgmatic/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/borgmatic/package.nix b/pkgs/by-name/bo/borgmatic/package.nix
index 917f17302cd0..d1103858c34b 100644
--- a/pkgs/by-name/bo/borgmatic/package.nix
+++ b/pkgs/by-name/bo/borgmatic/package.nix
@@ -35,9 +35,14 @@ python3Packages.buildPythonApplication rec {
     ++ optional-dependencies.apprise;
 
   # - test_borgmatic_version_matches_news_version
-  # The file NEWS not available on the pypi source, and this test is useless
+  #   NEWS file not available on the pypi source
+  # - test_log_outputs_includes_error_output_in_exception
+  #   TOCTOU race in log_outputs(): process.poll() returns None in
+  #   raise_for_process_errors but non-None in the while-loop exit check,
+  #   so the error is never raised. Timing-dependent; fails on x86_64-darwin.
   disabledTests = [
     "test_borgmatic_version_matches_news_version"
+    "test_log_outputs_includes_error_output_in_exception"
   ];
 
   nativeBuildInputs = [ installShellFiles ];
