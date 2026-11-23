From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openroad: fix build with swig 4.5
Date: Mon, 23 Nov 2026 16:45:55 +0000
Message-ID: <592185.patch.61b803ad4cf1@nixpkgs.nixlore.dev>
In-Reply-To: <592185@nixpkgs.nixlore.dev>
References: <592185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592185/commits/61b803ad4cf17cda3906943aa3182216c8619c30
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

swig 4.5 dropped the Python 2 PyInt_*/PyString_* aliases used by the
odb bindings; map them the way swig 4.4 did.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 pkgs/by-name/op/openroad/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
index d57c2afb0214..3a0a272a700b 100644
--- a/pkgs/by-name/op/openroad/package.nix
+++ b/pkgs/by-name/op/openroad/package.nix
@@ -128,6 +128,13 @@ stdenv.mkDerivation (finalAttrs: {
     # as build steps (not just at runtime) to embed web/report assets.
     patchShebangs src/web/src/
 
+    # swig 4.5 dropped the Python 2 aliases; map them like swig 4.4 did.
+    sed -i -E \
+      -e 's/\bPyInt_(Check|FromLong)\b/PyLong_\1/g' \
+      -e 's/\bPyString_AsString\b/PyBytes_AsString/g' \
+      -e 's/\bPyString_FromString\b/PyUnicode_FromString/g' \
+      src/odb/src/swig/python/*.i
+
     # Disable CutGTests because it misses core manager implementation
     # and fails under strict Nix linking. Filed as issue #9563.
     if [ -f src/cut/test/cpp/CMakeLists.txt ]; then
