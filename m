From: "Marius DAVID" <git@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.explorerscript: Relax pybind11 version (fix compilation)
Date: Mon, 06 Oct 2025 16:31:57 +0000
Message-ID: <449192.patch.9561eb6ddf33@nixpkgs.nixlore.dev>
In-Reply-To: <449192@nixpkgs.nixlore.dev>
References: <449192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449192/commits/9561eb6ddf33fead23563fb3aa29c3ad538c4a32
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/explorerscript/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/explorerscript/default.nix b/pkgs/development/python-modules/explorerscript/default.nix
index e612e1fe1d9b..9ea011866ca0 100644
--- a/pkgs/development/python-modules/explorerscript/default.nix
+++ b/pkgs/development/python-modules/explorerscript/default.nix
@@ -28,6 +28,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
+      --replace-fail "pybind11>=2.13.6, < 2.14" "pybind11" \
       --replace-fail "scikit-build-core>=0.10.7, < 0.11" "scikit-build-core"
   '';
 
