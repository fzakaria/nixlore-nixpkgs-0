From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.bookmarks: patch to work with newer yazi
Date: Fri, 16 Oct 2026 21:39:00 +0000
Message-ID: <574998.patch.840f8583e2f3@nixpkgs.nixlore.dev>
In-Reply-To: <574998@nixpkgs.nixlore.dev>
References: <574998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574998/commits/840f8583e2f3887d4a78cf71a15a02f04812abdf
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/dedukun/bookmarks.yazi/issues/67
---
 pkgs/by-name/ya/yazi/plugins/bookmarks/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ya/yazi/plugins/bookmarks/default.nix b/pkgs/by-name/ya/yazi/plugins/bookmarks/default.nix
index bb97c06b595e..85a230e6dc0b 100644
--- a/pkgs/by-name/ya/yazi/plugins/bookmarks/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/bookmarks/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   mkYaziPlugin,
 }:
 mkYaziPlugin {
@@ -14,6 +15,13 @@ mkYaziPlugin {
     hash = "sha256-GQFBRB2aQqmmuKZ0BpcCAC4r0JFKqIANZNhUC98SlwY=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/sidhantunnithan/bookmarks.yazi/commit/f60eec36bdf2327efbcdd0db3405ad4e5359e774.patch";
+      hash = "sha256-XNPPH7ajl3V6eZkbpRWsMXihbJt8LbrY5eNwnOsAcUo=";
+    })
+  ];
+
   meta = {
     description = "Yazi plugin that adds the basic functionality of vi-like marks";
     homepage = "https://github.com/dedukun/bookmarks.yazi";
