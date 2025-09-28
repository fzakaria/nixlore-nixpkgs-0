From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/sources: add Pijul to cleanSource
Date: Sun, 28 Sep 2025 18:07:48 +0000
Message-ID: <446955.patch.e6e1581d39e7@nixpkgs.nixlore.dev>
In-Reply-To: <446955@nixpkgs.nixlore.dev>
References: <446955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446955/commits/e6e1581d39e73084bf4b53d3690c1b6d1fe87845
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/lib/sources.nix b/lib/sources.nix
index 5dff2651d354..171eefd0df89 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -44,7 +44,13 @@ let
         baseName == ".git"
         ||
           type == "directory"
-          && (baseName == ".svn" || baseName == "CVS" || baseName == ".hg" || baseName == ".jj")
+          && (
+            baseName == ".svn"
+            || baseName == "CVS"
+            || baseName == ".hg"
+            || baseName == ".jj"
+            || baseName == ".pijul"
+          )
       )
       ||
         # Filter out editor backup / swap files.
