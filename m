From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.gstools-cython: relax overly strict Cython dependency
Date: Sat, 06 Sep 2025 18:38:50 +0000
Message-ID: <440738.patch.1275d4bfc303@nixpkgs.nixlore.dev>
In-Reply-To: <440738@nixpkgs.nixlore.dev>
References: <440738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440738/commits/1275d4bfc303fba33c82c9bb3ff9e3e9902915fa
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gstools-cython/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/gstools-cython/default.nix b/pkgs/development/python-modules/gstools-cython/default.nix
index b26692f51392..62da676f50be 100644
--- a/pkgs/development/python-modules/gstools-cython/default.nix
+++ b/pkgs/development/python-modules/gstools-cython/default.nix
@@ -23,6 +23,11 @@ buildPythonPackage rec {
     hash = "sha256-Kzn/ThLjTGy3ZYIkTwCV1wi22c7rWo4u/L3llppC6wQ=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "Cython>=3.0.10,<3.1.0" "Cython>=3.1.0,<4.0.0"
+  '';
+
   build-system = [
     cython
     extension-helpers
