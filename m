From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pykrige: relax numpy upper bound
Date: Sun, 20 Jul 2025 18:47:07 +0000
Message-ID: <426988.patch.d6a9bae2976c@nixpkgs.nixlore.dev>
In-Reply-To: <426988@nixpkgs.nixlore.dev>
References: <426988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426988/commits/d6a9bae2976c121de9987a2014773e2b564d9520
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykrige/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pykrige/default.nix b/pkgs/development/python-modules/pykrige/default.nix
index 41e928f5587d..984847a47c0c 100644
--- a/pkgs/development/python-modules/pykrige/default.nix
+++ b/pkgs/development/python-modules/pykrige/default.nix
@@ -31,6 +31,11 @@ buildPythonPackage rec {
     hash = "sha256-9f8SNlt4qiTlXgx2ica9Y8rmnYzQ5VarvFRfoZ9bSsY=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "numpy>=2.0.0rc1,<2.3; python_version >= '3.9'" "numpy>=2.0.0";
+  '';
+
   build-system = [
     cython
     numpy
