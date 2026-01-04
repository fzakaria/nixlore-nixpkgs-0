From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tuf: allow build with hatchling > 1.27
Date: Sun, 04 Jan 2026 18:23:21 +0000
Message-ID: <476919.patch.be2a4ec4350f@nixpkgs.nixlore.dev>
In-Reply-To: <476919@nixpkgs.nixlore.dev>
References: <476919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476919/commits/be2a4ec4350fa35e8d71cbdc895fca94eb8afc3d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tuf/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/tuf/default.nix b/pkgs/development/python-modules/tuf/default.nix
index d8245d540bb6..e22c473fa5ff 100644
--- a/pkgs/development/python-modules/tuf/default.nix
+++ b/pkgs/development/python-modules/tuf/default.nix
@@ -23,6 +23,11 @@ buildPythonPackage rec {
     hash = "sha256-CPbZOpUYi7MWKLMj7kwTsmEkxLCf4wU7IOCcbzMkPlU=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail  "hatchling==1.27.0" "hatchling"
+  '';
+
   build-system = [
     flit-core
     hatchling
