From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.keystoneauth1: fix tests on darwin with sandbox
Date: Thu, 29 Oct 2026 13:32:15 +0000
Message-ID: <580507.patch.f12dca2a434c@nixpkgs.nixlore.dev>
In-Reply-To: <580507@nixpkgs.nixlore.dev>
References: <580507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580507/commits/f12dca2a434c94e711fbcc49790a527dddc1e3f9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keystoneauth1/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/keystoneauth1/default.nix b/pkgs/development/python-modules/keystoneauth1/default.nix
index 25681e8a7f09..1fd32131920f 100644
--- a/pkgs/development/python-modules/keystoneauth1/default.nix
+++ b/pkgs/development/python-modules/keystoneauth1/default.nix
@@ -56,6 +56,8 @@ buildPythonPackage rec {
     saml2 = [ lxml ];
   };
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     fixtures
     hacking
