From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] sbt-with-scala-native: mention the toolchain in the description
Date: Fri, 14 Aug 2026 21:12:03 +0000
Message-ID: <552788.patch.e2da40fd9ded@nixpkgs.nixlore.dev>
In-Reply-To: <552788@nixpkgs.nixlore.dev>
References: <552788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552788/commits/e2da40fd9dedd730b7e2f5140da03c0e754c257b
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It shares a derivation name with plain sbt, which is one of the two
conventions in the tree, so the description is what tells them apart in
nix search and nix profile list.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/sb/sbt-with-scala-native/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sb/sbt-with-scala-native/package.nix b/pkgs/by-name/sb/sbt-with-scala-native/package.nix
index 012b5507494c..03174906097e 100644
--- a/pkgs/by-name/sb/sbt-with-scala-native/package.nix
+++ b/pkgs/by-name/sb/sbt-with-scala-native/package.nix
@@ -36,4 +36,8 @@ sbt.overrideAttrs (previousAttrs: {
       }" \
       --set NIX_CFLAGS_LINK "-lc++"
   '';
+
+  meta = previousAttrs.meta // {
+    description = previousAttrs.meta.description + ", with the Scala Native toolchain";
+  };
 })
