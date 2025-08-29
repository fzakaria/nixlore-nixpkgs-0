From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-scim2: unbreak
Date: Fri, 29 Aug 2025 23:03:13 +0000
Message-ID: <438419.patch.b1dd43c020f5@nixpkgs.nixlore.dev>
In-Reply-To: <438419@nixpkgs.nixlore.dev>
References: <438419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438419/commits/b1dd43c020f5ff11a93c230ff8cd5229c26c9c3e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-scim2/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/django-scim2/default.nix b/pkgs/development/python-modules/django-scim2/default.nix
index fa91f8fe1e76..ecaf9502c8e3 100644
--- a/pkgs/development/python-modules/django-scim2/default.nix
+++ b/pkgs/development/python-modules/django-scim2/default.nix
@@ -28,13 +28,6 @@ buildPythonPackage rec {
     hash = "sha256-OsfC6Jc/oQl6nzy3Nr3vkY+XicRxUoV62hK8MHa3LJ8=";
   };
 
-  # remove this when upstream releases a new version > 0.19.0
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "poetry>=0.12" "poetry-core>=1.5.2" \
-      --replace-fail "poetry.masonry.api" "poetry.core.masonry.api"
-  '';
-
   build-system = [ poetry-core ];
 
   dependencies = [
