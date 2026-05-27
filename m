From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] activitywatch: pin aw-webui nodejs version
Date: Wed, 27 May 2026 09:07:31 +0000
Message-ID: <524739.patch.659c7f088fab@nixpkgs.nixlore.dev>
In-Reply-To: <524739@nixpkgs.nixlore.dev>
References: <524739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524739/commits/659c7f088fabd03d9b76d55fb4b9f65d729b4e69
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect it was commit 0968bb28e2dd918c3228895ef76ffda0fdf1b5f3 that
broke the build with nodejs_24, presumably because of npm updating from
11.11.1 to 11.12.1.

(cherry picked from commit 78df8f88a5b5273df70629a07d0cf4dac50ee1cc)
---
 pkgs/applications/office/activitywatch/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
index a1d2ec066635..8b291b54995b 100644
--- a/pkgs/applications/office/activitywatch/default.nix
+++ b/pkgs/applications/office/activitywatch/default.nix
@@ -14,6 +14,7 @@
   qtsvg,
   xdg-utils,
   replaceVars,
+  nodejs_22,
   buildNpmPackage,
 }:
 
@@ -234,6 +235,7 @@ rec {
 
     src = "${sources}/aw-server-rust/aw-webui";
 
+    nodejs = nodejs_22;
     npmDepsHash = "sha256-fPk7UpKuO3nEN1w+cf9DIZIG1+XRUk6PJfVmtpC30XE=";
 
     makeCacheWritable = true;
