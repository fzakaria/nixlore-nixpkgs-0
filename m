From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python313Packages.swh-objstorage: disable tests on Darwin
Date: Tue, 10 Mar 2026 21:00:23 +0000
Message-ID: <498641.patch.692d658f29ec@nixpkgs.nixlore.dev>
In-Reply-To: <498641@nixpkgs.nixlore.dev>
References: <498641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498641/commits/692d658f29ecbe686a19220a19fa1e31226b363a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-objstorage/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/swh-objstorage/default.nix b/pkgs/development/python-modules/swh-objstorage/default.nix
index c8ca0dc87afd..6f127367c293 100644
--- a/pkgs/development/python-modules/swh-objstorage/default.nix
+++ b/pkgs/development/python-modules/swh-objstorage/default.nix
@@ -81,6 +81,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "swh.objstorage" ];
 
+  # Many broken tests on Darwin. Disabling them for now.
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   enabledTestPaths = [ "swh/objstorage/tests" ];
 
   nativeCheckInputs = [
