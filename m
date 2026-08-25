From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages: add extend throw to guide users
Date: Tue, 25 Aug 2026 01:56:40 +0000
Message-ID: <556282.patch.d9632cf486b2@nixpkgs.nixlore.dev>
In-Reply-To: <556282@nixpkgs.nixlore.dev>
References: <556282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556282/commits/d9632cf486b265b34922874be68b19b898cf3111
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
index 5e7622a3c11b..ac2536a46c92 100644
--- a/pkgs/development/beam-modules/default.nix
+++ b/pkgs/development/beam-modules/default.nix
@@ -91,6 +91,11 @@ makeScopeWithSplicing' {
 
     }
     // lib.optionalAttrs config.allowAliases {
+      extend = throw ''
+        'beamPackages.extend' has been replaced by 'beamPackages.overrideScope'
+
+        See examples at https://nixos.org/manual/nixpkgs/unstable/#sec-beam
+      ''; # added 2026-08-24
       webdriver = throw "'beamPackages.webdriver' has been removed."; # added 2026-07-29
     };
 
