From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.keba-kecontact: 1.3.0 -> 4.3.2
Date: Fri, 11 Dec 2026 08:02:17 +0000
Message-ID: <600668.patch.c0edc843612b@nixpkgs.nixlore.dev>
In-Reply-To: <600668@nixpkgs.nixlore.dev>
References: <600668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600668/commits/c0edc843612be4b7d3e7e18c6b1bbc5180bd27e4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dannerph/keba-kecontact/releases/tag/4.3.2
---
 pkgs/development/python-modules/keba-kecontact/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/keba-kecontact/default.nix b/pkgs/development/python-modules/keba-kecontact/default.nix
index f2c716936d19..fb5faad32caa 100644
--- a/pkgs/development/python-modules/keba-kecontact/default.nix
+++ b/pkgs/development/python-modules/keba-kecontact/default.nix
@@ -4,25 +4,27 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
+  ifaddr,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "keba-kecontact";
-  version = "1.3.0";
+  version = "4.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dannerph";
     repo = "keba-kecontact";
     tag = finalAttrs.version;
-    hash = "sha256-ydCzDXUGtgipTBB6KwvhWE0N+Go3JmYo7czEZ7FW8ak=";
+    hash = "sha256-4HPN1MHE3yGSRTguSGagAYMZ5gfBFq5E5KGnYbdngTU=";
   };
 
   build-system = [ hatchling ];
 
   dependencies = [
     asyncio-dgram
+    ifaddr
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
