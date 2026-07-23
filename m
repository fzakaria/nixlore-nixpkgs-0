From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.swh-export: enable `__darwinAllowLocalNetworking`
Date: Thu, 23 Jul 2026 21:20:34 +0000
Message-ID: <545038.patch.0496e7614483@nixpkgs.nixlore.dev>
In-Reply-To: <545038@nixpkgs.nixlore.dev>
References: <545038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545038/commits/0496e7614483276efa53e1791c94fbeca4e6b2b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Moraxyc <i@qaq.li>
---
 pkgs/development/python-modules/swh-export/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/swh-export/default.nix b/pkgs/development/python-modules/swh-export/default.nix
index 0190098afa1c..a9f1dadd28b3 100644
--- a/pkgs/development/python-modules/swh-export/default.nix
+++ b/pkgs/development/python-modules/swh-export/default.nix
@@ -71,6 +71,9 @@ buildPythonPackage (finalAttrs: {
     pkgs.pv
   ];
 
+  # Kafka tests use librdkafka's mock broker bound to the loopback interface.
+  __darwinAllowLocalNetworking = true;
+
   disabledTests = [
     # I don't know how to fix the following error
     # E       fixture 'kafka_server' not found
