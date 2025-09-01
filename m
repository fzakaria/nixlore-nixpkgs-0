From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] josm: fix update script
Date: Mon, 01 Sep 2025 11:47:22 +0000
Message-ID: <439155.patch.5dcc22a5a8c7@nixpkgs.nixlore.dev>
In-Reply-To: <439155@nixpkgs.nixlore.dev>
References: <439155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439155/commits/5dcc22a5a8c753dc9b7d0e4988a676721c01e6a9
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to an oversight the github source hash isn't always the same as the
one on svn.
---
 pkgs/by-name/jo/josm/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/josm/update.sh b/pkgs/by-name/jo/josm/update.sh
index b41781434c91..9f40ee0cca20 100755
--- a/pkgs/by-name/jo/josm/update.sh
+++ b/pkgs/by-name/jo/josm/update.sh
@@ -11,7 +11,7 @@ version="$(curl https://josm.openstreetmap.de/apt/pool/universe/j/josm/ |
   sort -n |
   tail -n1)"
 
-pkgHash="$(nurl -H https://github.com/JOSM/josm "$version-tested")"
+pkgHash="$(nurl -f fetchsvn -H https://josm.openstreetmap.de/svn/trunk/native/linux/tested "$version")"
 
 update-source-version josm "$version" --source-key=srcs.jar
 update-source-version josm "$version" --ignore-same-version --source-key=srcs.macosx
