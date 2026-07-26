From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.policy-sentry: use pyprojectVersionPatchHook
Date: Sun, 26 Jul 2026 10:32:26 +0000
Message-ID: <545906.patch.cd8efc229e21@nixpkgs.nixlore.dev>
In-Reply-To: <545906@nixpkgs.nixlore.dev>
References: <545906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545906/commits/cd8efc229e21ba1d14424803f5339bf7ce36079d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/policy-sentry/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/policy-sentry/default.nix b/pkgs/development/python-modules/policy-sentry/default.nix
index 359c350f0f91..e9af680fd06f 100644
--- a/pkgs/development/python-modules/policy-sentry/default.nix
+++ b/pkgs/development/python-modules/policy-sentry/default.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   hatchling,
   orjson,
+  pyprojectVersionPatchHook,
   pytestCheckHook,
   pyyaml,
   requests,
@@ -28,6 +29,8 @@ buildPythonPackage rec {
 
   build-system = [ hatchling ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     beautifulsoup4
     click
