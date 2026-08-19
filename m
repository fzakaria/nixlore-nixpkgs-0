From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylitterbot: fix tests on Darwin
Date: Wed, 19 Aug 2026 18:03:32 +0000
Message-ID: <554391.patch.cd80bbf2f273@nixpkgs.nixlore.dev>
In-Reply-To: <554391@nixpkgs.nixlore.dev>
References: <554391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554391/commits/cd80bbf2f273148f522bb3bff05fd44060da79ef
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylitterbot/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pylitterbot/default.nix b/pkgs/development/python-modules/pylitterbot/default.nix
index c139deeb00d8..37505091f67c 100644
--- a/pkgs/development/python-modules/pylitterbot/default.nix
+++ b/pkgs/development/python-modules/pylitterbot/default.nix
@@ -23,6 +23,8 @@ buildPythonPackage (finalAttrs: {
   version = "2025.6.4";
   pyproject = true;
 
+  __darwinAllowLocalNetworking = true;
+
   src = fetchFromGitHub {
     owner = "natekspencer";
     repo = "pylitterbot";
