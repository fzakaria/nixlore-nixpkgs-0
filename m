From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.confluent-kafka: fix hung build in darwin sandbox
Date: Mon, 24 Aug 2026 00:41:09 +0000
Message-ID: <555909.patch.d26a8b9bf9be@nixpkgs.nixlore.dev>
In-Reply-To: <555909@nixpkgs.nixlore.dev>
References: <555909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555909/commits/d26a8b9bf9be8d2032002c1f5161614ad4b2d063
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/confluent-kafka/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/confluent-kafka/default.nix b/pkgs/development/python-modules/confluent-kafka/default.nix
index 3ec227e17363..d016506f5344 100644
--- a/pkgs/development/python-modules/confluent-kafka/default.nix
+++ b/pkgs/development/python-modules/confluent-kafka/default.nix
@@ -113,6 +113,9 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
+  # test suite starts a real localhost server; hangs without this on darwin
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     cachetools
     orjson
