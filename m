From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.confluent-kafka: fix hung build in darwin sandbox
Date: Tue, 01 Sep 2026 06:08:21 +0000
Message-ID: <558687.patch.3f018f956515@nixpkgs.nixlore.dev>
In-Reply-To: <558687@nixpkgs.nixlore.dev>
References: <558687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558687/commits/3f018f95651575f0b47ad094b7fd9cb3838de6d9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d26a8b9bf9be8d2032002c1f5161614ad4b2d063)
---
 pkgs/development/python-modules/confluent-kafka/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/confluent-kafka/default.nix b/pkgs/development/python-modules/confluent-kafka/default.nix
index 24e3fd374d86..bfb55dc02c4a 100644
--- a/pkgs/development/python-modules/confluent-kafka/default.nix
+++ b/pkgs/development/python-modules/confluent-kafka/default.nix
@@ -84,6 +84,9 @@ buildPythonPackage rec {
     ];
   };
 
+  # test suite starts a real localhost server; hangs without this on darwin
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     cachetools
     orjson
