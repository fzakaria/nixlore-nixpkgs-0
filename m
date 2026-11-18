From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.invocations: relax pip dependency
Date: Wed, 18 Nov 2026 04:35:16 +0000
Message-ID: <589752.patch.6d0ba3099f6a@nixpkgs.nixlore.dev>
In-Reply-To: <589752@nixpkgs.nixlore.dev>
References: <589752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589752/commits/6d0ba3099f6a569fb75d6c368d627b23665c1fcf
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/invocations/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/invocations/default.nix b/pkgs/development/python-modules/invocations/default.nix
index d0603e412008..22c4e785859a 100644
--- a/pkgs/development/python-modules/invocations/default.nix
+++ b/pkgs/development/python-modules/invocations/default.nix
@@ -34,7 +34,8 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "semantic_version>=2.4,<2.7" "semantic_version"
+      --replace-fail "semantic_version>=2.4,<2.7" "semantic_version" \
+      --replace-fail "pip~=25.2" "pip>=25.2"
   '';
 
   build-system = [ setuptools ];
