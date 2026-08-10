From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ical: fix tests on Darwin
Date: Mon, 10 Aug 2026 20:42:27 +0000
Message-ID: <551261.patch.6e20dd888327@nixpkgs.nixlore.dev>
In-Reply-To: <551261@nixpkgs.nixlore.dev>
References: <551261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551261/commits/6e20dd888327d4a44864b0b301aaff30523d902a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ical/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ical/default.nix b/pkgs/development/python-modules/ical/default.nix
index 1d53528df269..ed0fdbfdd579 100644
--- a/pkgs/development/python-modules/ical/default.nix
+++ b/pkgs/development/python-modules/ical/default.nix
@@ -53,6 +53,8 @@ buildPythonPackage (finalAttrs: {
 
   pytestFlags = [ "--benchmark-disable" ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "ical" ];
 
   meta = {
