From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pyhanko: fix darwin build
Date: Tue, 01 Dec 2026 12:02:00 +0000
Message-ID: <596078.patch.d7cfeec4f74a@nixpkgs.nixlore.dev>
In-Reply-To: <596078@nixpkgs.nixlore.dev>
References: <596078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596078/commits/d7cfeec4f74a00e47dee50a02ec47ce7ec614664
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/pyhanko/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyhanko/default.nix b/pkgs/development/python-modules/pyhanko/default.nix
index 3d8870bacda4..9a9622dae3c8 100644
--- a/pkgs/development/python-modules/pyhanko/default.nix
+++ b/pkgs/development/python-modules/pyhanko/default.nix
@@ -133,6 +133,15 @@ buildPythonPackage (finalAttrs: {
     "test_ts_fetch_requests"
   ];
 
+  # oscrypto reads the macOS system trust store through the Security framework,
+  # which fails in the sandbox; like the Linux sandbox, use no system roots
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    cat > conftest.py <<EOF
+    import oscrypto.trust_list
+    oscrypto.trust_list.extract_from_system = lambda *args, **kwargs: []
+    EOF
+  '';
+
   __darwinAllowLocalNetworking = true;
 
   pythonImportsCheck = [ "pyhanko" ];
@@ -172,7 +181,5 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/MatthiasValvekens/pyHanko/blob/${finalAttrs.src.tag}/docs/changelog.rst#pyhanko";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.antonmosich ];
-    # OSError: One or more parameters passed to a function were not valid.
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
