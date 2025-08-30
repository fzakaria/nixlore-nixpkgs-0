From: "Adrian Pistol" <vifino@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syslogng: fix gRPC plugins missing symbols
Date: Sat, 30 Aug 2025 07:41:52 +0000
Message-ID: <438539.patch.e77030d05d25@nixpkgs.nixlore.dev>
In-Reply-To: <438539@nixpkgs.nixlore.dev>
References: <438539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438539/commits/e77030d05d25a75d033505e031b4f541d9a6db77
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syslogng/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syslogng/package.nix b/pkgs/by-name/sy/syslogng/package.nix
index 91739e82fe0b..ca2de5eceddf 100644
--- a/pkgs/by-name/sy/syslogng/package.nix
+++ b/pkgs/by-name/sy/syslogng/package.nix
@@ -35,8 +35,7 @@
   gperf,
   withGrpc ? true,
   grpc,
-  # see https://github.com/syslog-ng/syslog-ng/pull/5263
-  protobuf_29,
+  protobuf,
 }:
 let
   python-deps =
@@ -111,7 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
     rdkafka
   ]
   ++ (lib.optionals withGrpc [
-    protobuf_29
+    protobuf
     grpc
   ]);
 
