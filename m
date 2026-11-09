From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pulsar-client: disable tests that require a broker
Date: Mon, 09 Nov 2026 16:41:51 +0000
Message-ID: <585565.patch.0ba916cc5990@nixpkgs.nixlore.dev>
In-Reply-To: <585565@nixpkgs.nixlore.dev>
References: <585565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585565/commits/0ba916cc59903b1e3e57f57479523a4dadc0b369
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 .../python-modules/pulsar-client/default.nix        | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pulsar-client/default.nix b/pkgs/development/python-modules/pulsar-client/default.nix
index b97531491206..be13a5a65966 100644
--- a/pkgs/development/python-modules/pulsar-client/default.nix
+++ b/pkgs/development/python-modules/pulsar-client/default.nix
@@ -22,9 +22,6 @@
   protobuf,
   ratelimit,
 
-  # tests
-  unittestCheckHook,
-
   # for meta.broken
   stdenv,
 }:
@@ -79,14 +76,8 @@ buildPythonPackage (finalAttrs: {
     avro = [ fastavro ];
   };
 
-  nativeCheckInputs = [
-    unittestCheckHook
-  ]
-  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
-
-  unittestFlags = [
-    "--start-directory=test"
-  ];
+  # tests require a running Pulsar broker
+  doCheck = false;
 
   pythonImportsCheck = [ "pulsar" ];
 
