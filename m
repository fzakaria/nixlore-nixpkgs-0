From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] elvis-erlang: 5.0.2 -> 5.0.3
Date: Sat, 28 Mar 2026 22:04:42 +0000
Message-ID: <504509.patch.a0f50bab3623@nixpkgs.nixlore.dev>
In-Reply-To: <504509@nixpkgs.nixlore.dev>
References: <504509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504509/commits/a0f50bab3623e0b415485b04c71b5dad90a6eacd
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../beam-modules/elvis-erlang/default.nix     |  4 ++--
 .../beam-modules/elvis-erlang/rebar-deps.nix  | 21 ++++---------------
 2 files changed, 6 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/beam-modules/elvis-erlang/default.nix b/pkgs/development/beam-modules/elvis-erlang/default.nix
index 605fd728534a..c1f8d4d4d3a9 100644
--- a/pkgs/development/beam-modules/elvis-erlang/default.nix
+++ b/pkgs/development/beam-modules/elvis-erlang/default.nix
@@ -11,12 +11,12 @@
 rebar3Relx rec {
   releaseType = "escript";
   pname = "elvis-erlang";
-  version = "5.0.2";
+  version = "5.0.3";
 
   src = fetchFromGitHub {
     owner = "inaka";
     repo = "elvis";
-    hash = "sha256-QGA9vAWMgRhKHKc0XdoAymssFJSMM/xYDvKY6NC0Yys=";
+    hash = "sha256-4fr44qTMSc5X12aMSAOUk2gfZcJZsaCCoBMoOg6l7zE=";
     tag = version;
   };
 
diff --git a/pkgs/development/beam-modules/elvis-erlang/rebar-deps.nix b/pkgs/development/beam-modules/elvis-erlang/rebar-deps.nix
index 207c83bf3b74..2dfe5d698303 100644
--- a/pkgs/development/beam-modules/elvis-erlang/rebar-deps.nix
+++ b/pkgs/development/beam-modules/elvis-erlang/rebar-deps.nix
@@ -12,16 +12,6 @@ in
 let
   self = packages // (overrides self packages);
   packages = with self; {
-    zipper = builder {
-      name = "zipper";
-      version = "1.1.0";
-      src = fetchHex {
-        pkg = "zipper";
-        version = "1.1.0";
-        sha256 = "sha256-RkTIOug+88CYYMte1Zewx1n7vNZK1bAKYvUa5IrvdTU=";
-      };
-      beamDeps = [ ];
-    };
     katana_code = builder {
       name = "katana_code";
       version = "2.4.3";
@@ -44,16 +34,13 @@ let
     };
     elvis_core = builder {
       name = "elvis_core";
-      version = "5.0.2";
+      version = "5.0.3";
       src = fetchHex {
         pkg = "elvis_core";
-        version = "5.0.2";
-        sha256 = "sha256-SFa4TuS6ENxtjKBAoS2tZ5yXAuBRFIADvTsfsYUTxdc=";
+        version = "5.0.3";
+        sha256 = "sha256-nGWgQqVCYwB0K4mueG9ynWshjyFFyzYLi7x807Powmw=";
       };
-      beamDeps = [
-        katana_code
-        zipper
-      ];
+      beamDeps = [ katana_code ];
     };
   };
 in
