From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.loompy: fix for latest Numba
Date: Mon, 05 Oct 2026 21:15:13 +0000
Message-ID: <570631.patch.a73e1805bd90@nixpkgs.nixlore.dev>
In-Reply-To: <570631@nixpkgs.nixlore.dev>
References: <570631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570631/commits/a73e1805bd90c2aeeca05749bcec4ddaed3acbca
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/loompy/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/loompy/default.nix b/pkgs/development/python-modules/loompy/default.nix
index b8e3df74c1c4..a80297af8de9 100644
--- a/pkgs/development/python-modules/loompy/default.nix
+++ b/pkgs/development/python-modules/loompy/default.nix
@@ -35,6 +35,11 @@ let
 
     nativeCheckInputs = [ pytestCheckHook ];
 
+    # Needed for Numba disk-based cache
+    preBuild = ''
+      export HOME="$(mktemp -d)"
+    '';
+
     # Deprecated numpy attributes access
     disabledTests = [
       "test_scan_with_default_ordering"
