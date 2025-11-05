From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] victoriametrics: 1.128.0 -> 1.129.1
Date: Wed, 05 Nov 2025 20:28:28 +0000
Message-ID: <458577.c3493237817@nixpkgs.nixlore.dev>
In-Reply-To: <458577@nixpkgs.nixlore.dev>
References: <458577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458577#issuecomment-3493237817
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as i can see we now finally really need go1.25 here.

In 25.05 go1.24 is the default version

```patch
diff --git a/pkgs/by-name/vi/victoriametrics/package.nix b/pkgs/by-name/vi/victoriametrics/package.nix
index 01947a14c6aa..deefde2b51d4 100644
--- a/pkgs/by-name/vi/victoriametrics/package.nix
+++ b/pkgs/by-name/vi/victoriametrics/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGoModule,
+  buildGo125Module,
   fetchFromGitHub,
   nixosTests,
   withServer ? true, # the actual metrics server
@@ -12,7 +12,7 @@
   withVictoriaLogs ? true, # logs server
 }:
 
-buildGoModule (finalAttrs: {
+buildGo125Module (finalAttrs: {
   pname = "VictoriaMetrics";
   version = "1.129.1";
 
```

builds fine for me. Can we push such a thing to the backport branch, or should i create a separate backport pr?
