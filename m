From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] lib/sources: add Pijul to cleanSource
Date: Sat, 04 Oct 2025 14:58:27 +0000
Message-ID: <448555.patch.e6e1581d39e7@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/e6e1581d39e73084bf4b53d3690c1b6d1fe87845
X-GitHub-Login: dramforever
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
