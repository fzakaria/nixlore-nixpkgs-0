From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] buildEnv: fix passthru merging
Date: Tue, 12 Aug 2025 00:20:44 +0000
Message-ID: <432957.patch.7269072659f4@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957/commits/7269072659f41fdfc11ec5d3198925f911b4bb1d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merge derivationArgs.passthru into the passthru chain so that passthru attributes passed via derivationArgs are not silently dropped.
---
 pkgs/build-support/buildenv/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index 996034a01bb9..a3d8f38808d0 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -121,6 +121,10 @@ lib.makeOverridable (
           (lib.remove null)
         ];
       in
+      assert
+        args ? name
+        || (args ? pname && args ? version)
+        || throw "buildEnv: expects arguments 'pname' and 'version', or 'name'";
       compatArgs
       // derivationArgs
       // {
@@ -158,6 +162,7 @@ lib.makeOverridable (
           # The `paths` attribute is referenced and overridden from passthru
           inherit paths;
         }
+        // derivationArgs.passthru or { }
         // passthru;
       };
 
