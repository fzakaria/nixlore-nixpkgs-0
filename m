From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] or-tools: fix build with swig 4.5
Date: Mon, 23 Nov 2026 16:45:54 +0000
Message-ID: <592185.patch.0a4bbaf5d048@nixpkgs.nixlore.dev>
In-Reply-To: <592185@nixpkgs.nixlore.dev>
References: <592185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592185/commits/0a4bbaf5d048f58b63bf0ac4b3c36e5ea06d7a21
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

swig 4.5 dropped the Python 2 PyInt_* aliases.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 pkgs/by-name/or/or-tools/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
index d6be87748ada..c47f546c55eb 100644
--- a/pkgs/by-name/or/or-tools/package.nix
+++ b/pkgs/by-name/or/or-tools/package.nix
@@ -121,6 +121,11 @@ stdenv.mkDerivation (finalAttrs: {
     find . -iname \*CMakeLists.txt -exec sed -i -e 's/pybind11_native_proto_caster/pybind11_protobuf::pybind11_native_proto_caster/' '{}' \;
     sed -i -e 's/TARGET pybind11_native_proto_caster/TARGET pybind11_protobuf::pybind11_native_proto_caster/' cmake/check_deps.cmake
     sed -i -e "/protobuf/ { s/.*,/'protobuf >= 5.26',/ }" ortools/python/setup.py.in
+  ''
+  # swig 4.5 dropped the Python 2 PyInt_* aliases
+  + ''
+    grep -rlE 'PyInt_(Check|AsLong|FromLong)\b' ortools \
+      | xargs sed -i -E 's/\bPyInt_(Check|AsLong|FromLong)\b/PyLong_\1/g'
   '';
 
   cmakeFlags = [
