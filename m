From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pantheon.elementary-icon-theme: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:00:39 +0000
Message-ID: <598333.patch.6b71299ea6ce@nixpkgs.nixlore.dev>
In-Reply-To: <598333@nixpkgs.nixlore.dev>
References: <598333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598333/commits/6b71299ea6ce1f4c26b5dbfa25f455c2fa695a26
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pantheon/artwork/elementary-icon-theme/default.nix        | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/pantheon/artwork/elementary-icon-theme/default.nix b/pkgs/desktops/pantheon/artwork/elementary-icon-theme/default.nix
index fdacba58af80..75d8f103740c 100644
--- a/pkgs/desktops/pantheon/artwork/elementary-icon-theme/default.nix
+++ b/pkgs/desktops/pantheon/artwork/elementary-icon-theme/default.nix
@@ -23,8 +23,12 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-WrZxhr7ybIx9CK5zG5Fq6udPt+0HRQIPSwxkCF2tPps=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     gtk3
+    hicolor-icon-theme # Setup hook symlinks inherited parent icon themes
     librsvg
     meson
     ninja
