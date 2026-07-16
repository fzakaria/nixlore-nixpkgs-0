From: "Daisy Ecay" <daisy@ecay.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bump version of pip-chill
Date: Thu, 16 Jul 2026 21:30:09 +0000
Message-ID: <542718.patch.1683723ceb7f@nixpkgs.nixlore.dev>
In-Reply-To: <542718@nixpkgs.nixlore.dev>
References: <542718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542718/commits/1683723ceb7f4363c8072652bab263b26a894a1e
X-GitHub-Login: aecay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pulls in the upstream fix for nixos/nixpkgs#540545
---
 pkgs/development/python-modules/pip-chill/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pip-chill/default.nix b/pkgs/development/python-modules/pip-chill/default.nix
index af2f90af0b5d..e9caa8c7cab0 100644
--- a/pkgs/development/python-modules/pip-chill/default.nix
+++ b/pkgs/development/python-modules/pip-chill/default.nix
@@ -16,8 +16,10 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "rbanffy";
     repo = "pip-chill";
-    tag = "v${version}";
-    hash = "sha256-oWq3UWBL5nsCBUkaElashZKvm7pN3StJNubgU++8YFs=";
+    # The release is tagged in PyPI but not in the git repo, so we have to use
+    # the commit SHA directly
+    rev = "e978cc0a0ced8cce685db92fcf4f5ab3fca6f21e";
+    hash = "sha256-Sn7BfNnslLaVcCJsEMgZaOubD4YfkuO6VhX7aS+7yxg=";
   };
 
   build-system = [ setuptools ];
