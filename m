From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.sigstore-models: 0.0.5 -> 0.0.6
Date: Sun, 11 Jan 2026 11:06:54 +0000
Message-ID: <478988.patch.5703774413a0@nixpkgs.nixlore.dev>
In-Reply-To: <478988@nixpkgs.nixlore.dev>
References: <478988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478988/commits/5703774413a0b1579901d015fe31107b2e25c92e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/astral-sh/sigstore-models/releases/tag/v0.0.6
---
 .../python-modules/sigstore-models/default.nix     | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/sigstore-models/default.nix b/pkgs/development/python-modules/sigstore-models/default.nix
index 5bda1519e17d..2fcbf514d4af 100644
--- a/pkgs/development/python-modules/sigstore-models/default.nix
+++ b/pkgs/development/python-modules/sigstore-models/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   pydantic,
   typing-extensions,
   uv-build,
@@ -11,25 +10,16 @@
 
 buildPythonPackage rec {
   pname = "sigstore-models";
-  version = "0.0.5";
+  version = "0.0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "astral-sh";
     repo = "sigstore-models";
     tag = "v${version}";
-    hash = "sha256-zlIZzfgHZPEuiZu3JNX74Cg1jPNaO1HUhMtpxoyOoqk=";
+    hash = "sha256-XuCTS5rADDaCVRZprgEtJVUdGWX3ORij7kXPn87y+m4=";
   };
 
-  patches = [
-    # https://github.com/astral-sh/sigstore-models/pull/4
-    (fetchpatch2 {
-      name = "uv-build.patch";
-      url = "https://github.com/Prince213/sigstore-models/commit/0cbd46ce7ebc8a5d2825b8fc98147a9ba4b3be70.patch?full_index=1";
-      hash = "sha256-6DLhhHkGW2Ok9xwKx6YT5BkCqQNH/Ja/KEO9FHl4NXo=";
-    })
-  ];
-
   build-system = [ uv-build ];
 
   dependencies = [
