From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] fetchFromGitHub: pass githubBase to mkDerivation via derivationArgs
Date: Wed, 29 Oct 2025 15:30:57 +0000
Message-ID: <456751.patch.8bb3bbbf44c5@nixpkgs.nixlore.dev>
In-Reply-To: <456751@nixpkgs.nixlore.dev>
References: <456751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456751/commits/8bb3bbbf44c5af916de98e01829ca1e207df3679
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduce future test rebuilds when making githubBase overridable.
---
 pkgs/build-support/fetchgithub/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index ac8698caeb29..ae5ff338264a 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -129,6 +129,7 @@ lib.makeOverridable (
             inherit passthru;
             derivationArgs = {
               inherit
+                githubBase
                 owner
                 repo
                 ;
@@ -159,6 +160,7 @@ lib.makeOverridable (
             extension = "tar.gz";
             derivationArgs = {
               inherit
+                githubBase
                 owner
                 repo
                 tag
