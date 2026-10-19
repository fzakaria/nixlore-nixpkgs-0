From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgit2: disable failing Darwin test
Date: Mon, 19 Oct 2026 01:05:04 +0000
Message-ID: <575809.patch.951d897e4746@nixpkgs.nixlore.dev>
In-Reply-To: <575809@nixpkgs.nixlore.dev>
References: <575809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575809/commits/951d897e47460789b629053b88b2aa5e5c427c0b
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgit2/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libgit2/package.nix b/pkgs/by-name/li/libgit2/package.nix
index 2bf5b5cdf4ca..50efd755a613 100644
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
