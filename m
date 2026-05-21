From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib.generators.toGitINI: only define helper variables once
Date: Thu, 21 May 2026 22:33:24 +0000
Message-ID: <522818.patch.48a99a99fc23@nixpkgs.nixlore.dev>
In-Reply-To: <522818@nixpkgs.nixlore.dev>
References: <522818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522818/commits/48a99a99fc2336dc87d8aa091418a38c1d64c818
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 7b53d3912822..0b8393e8ebe2 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -379,7 +379,6 @@ rec {
       See the [git-config documentation](https://git-scm.com/docs/git-config#_variables) for possible values.
   */
   toGitINI =
-    attrs:
     let
       mkSectionName =
         name:
@@ -427,7 +426,7 @@ rec {
 
       toINI_ = toINI { inherit mkKeyValue mkSectionName; };
     in
-    toINI_ (gitFlattenAttrs attrs);
+    attrs: toINI_ (gitFlattenAttrs attrs);
 
   /**
     `mkKeyValueDefault` wrapper that handles dconf INI quirks.
