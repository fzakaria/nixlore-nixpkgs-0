From: "Yannick Schneider" <ym@ymarkus.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matterbridge: 1.26.0-unstable-2024-08-27 -> unstable-2026-06-05-5000072
Date: Tue, 09 Jun 2026 15:58:26 +0000
Message-ID: <529989.patch.5fcc171532f3@nixpkgs.nixlore.dev>
In-Reply-To: <529989@nixpkgs.nixlore.dev>
References: <529989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529989/commits/5fcc171532f3acc4fd17612c721e4d90fd81d9dd
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md     |  2 +-
 maintainers/maintainer-list.nix          |  5 +++++
 pkgs/by-name/ma/matterbridge/package.nix | 23 +++++++++++++----------
 3 files changed, 19 insertions(+), 11 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 5e674df1f8da..ee0be37c24be 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -52,7 +52,7 @@
 
 ### Breaking changes {#sec-nixpkgs-release-26.11-lib-breaking}
 
-- Create the first release note entry in this section!
+- The source of the Matterbridge package (`pkgs.matterbridge`) was switched from https://github.com/42wim/matterbridge to https://github.com/matterbridge-org/matterbridge, as the old repository is not maintained anymore and doesn't work properly. This breaks some configurations made with the older version. Please check whether your configurations still work. There were no changes to the NixOS module itself.
 
 
 ### Deprecations {#sec-nixpkgs-release-26.11-lib-deprecations}
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 802dabdd269c..af58aca09848 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30499,6 +30499,11 @@
     githubId = 26011724;
     name = "Burim Augustin Berisa";
   };
+  ymarkus = {
+    name = "Yannick Schneider";
+    github = "ymarkus";
+    githubId = 62380378;
+  };
   ymatsiuk = {
     name = "Yurii Matsiuk";
     github = "ymatsiuk";
diff --git a/pkgs/by-name/ma/matterbridge/package.nix b/pkgs/by-name/ma/matterbridge/package.nix
index d847c02f3aa2..cd1b292d49a4 100644
--- a/pkgs/by-name/ma/matterbridge/package.nix
+++ b/pkgs/by-name/ma/matterbridge/package.nix
@@ -2,28 +2,31 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nomsteams ? true, # msteams uses a lot of RAM (3GB) while building, without msteams 0,5GB
+  nozulip ? false
 }:
 
 buildGoModule {
   pname = "matterbridge";
-  version = "1.26.0-unstable-2024-08-27";
+  version = "unstable-2026-06-05-5000072";
 
   src = fetchFromGitHub {
-    owner = "42wim";
+    owner = "matterbridge-org";
     repo = "matterbridge";
-    rev = "c4157a4d5b49fce79c80a30730dc7c404bacd663";
-    hash = "sha256-ZnNVDlrkZd/I0NWmQMZzJ3RIruH0ARoVKJ4EyYVdMiw=";
+    rev = "50000724391eec1cf368ba615ee8973dede97a98";
+    hash = "sha256-fgYbHKQytC7Lq6ksHTN7pnqTJF1Rb0D1DB7BCjkjdXw=";
   };
 
   subPackages = [ "." ];
 
-  vendorHash = null;
+  tags = [ "goolm" ] ++ lib.optionals nomsteams [ "nomsteams" ] ++ lib.optionals nozulip [ "nozulip" ];
+
+  vendorHash = "sha256-NsR2Np5QOXiwBsQ7tydU18eC789kpIAkYpMHmrQNmaI=";
 
   meta = {
-    description = "Simple bridge between Mattermost, IRC, XMPP, Gitter, Slack, Discord, Telegram, Rocket.Chat, Hipchat(via xmpp), Matrix and Steam";
-    homepage = "https://github.com/42wim/matterbridge";
-    license = with lib.licenses; [ asl20 ];
-    maintainers = with lib.maintainers; [ ryantm ];
+    description = "Multi-protocol chat bridge (IRC, Matrix, XMPP, Discord, Telegram, etc…) for Mattermost";
+    homepage = "https://github.com/matterbridge-org/matterbridge";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ ymarkus ];
     mainProgram = "matterbridge";
   };
-}
