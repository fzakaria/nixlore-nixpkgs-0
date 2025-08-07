From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.temporalio: Add nix-update-script
Date: Thu, 07 Aug 2025 12:24:19 +0000
Message-ID: <431733.patch.6ac8c3bd8d27@nixpkgs.nixlore.dev>
In-Reply-To: <431733@nixpkgs.nixlore.dev>
References: <431733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431733/commits/6ac8c3bd8d276f223ebe4701347cfc9e4bd59535
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/temporalio/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/temporalio/default.nix b/pkgs/development/python-modules/temporalio/default.nix
index 271031ee9090..2a8775ca4b86 100644
--- a/pkgs/development/python-modules/temporalio/default.nix
+++ b/pkgs/development/python-modules/temporalio/default.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   maturin,
   nexusrpc,
+  nix-update-script,
   pythonOlder,
   poetry-core,
   protobuf5,
@@ -78,6 +79,8 @@ buildPythonPackage rec {
     "temporalio.worker"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Temporal Python SDK";
     homepage = "https://temporal.io/";
