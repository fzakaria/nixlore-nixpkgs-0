From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgit2: disable failing Darwin test
Date: Thu, 03 Dec 2026 00:11:17 +0000
Message-ID: <596861.patch.6a2e28fedd41@nixpkgs.nixlore.dev>
In-Reply-To: <596861@nixpkgs.nixlore.dev>
References: <596861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596861/commits/6a2e28fedd410ddac2ac6eef70379d13039f8e21
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 951d897e47460789b629053b88b2aa5e5c427c0b)
---
 pkgs/by-name/li/libgit2/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libgit2/package.nix b/pkgs/by-name/li/libgit2/package.nix
index f6fec301ef4a..692020eff647 100644
--- a/pkgs/by-name/li/libgit2/package.nix
+++ b/pkgs/by-name/li/libgit2/package.nix
@@ -85,6 +85,11 @@ stdenv.mkDerivation (finalAttrs: {
     testArgs+=(-xrepo::init::extended_1)
     testArgs+=(-xrepo::template::extended_with_template_and_shared_mode)
 
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # macOS 27 returns EINVAL where earlier versions returned ENOTEMPTY.
+      testArgs+=(-xcheckout::icase::overwrites_links_for_folders_when_forced)
+    ''}
+
     (
       set -x
       ./libgit2_tests ''${testArgs[@]}
