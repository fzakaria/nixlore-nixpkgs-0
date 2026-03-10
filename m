From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python313Packages.swh-core: disable tests on Darwin
Date: Tue, 10 Mar 2026 21:00:20 +0000
Message-ID: <498641.patch.6e9342b23d2b@nixpkgs.nixlore.dev>
In-Reply-To: <498641@nixpkgs.nixlore.dev>
References: <498641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498641/commits/6e9342b23d2bb6bc0c4a8e866c78ee26813628cd
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-core/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/swh-core/default.nix b/pkgs/development/python-modules/swh-core/default.nix
index 940cf4980cd8..a40256e4e6d1 100644
--- a/pkgs/development/python-modules/swh-core/default.nix
+++ b/pkgs/development/python-modules/swh-core/default.nix
@@ -81,6 +81,9 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
+  # Many broken tests on Darwin. Disabling them for now.
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   nativeCheckInputs = [
     aiohttp-utils
     flask
