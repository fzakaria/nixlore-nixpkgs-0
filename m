From: "Ameer Taweel" <ameertaweel2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/sources: remove absolute path literals
Date: Mon, 27 Apr 2026 22:05:50 +0000
Message-ID: <514226.patch.ecf55714fe2a@nixpkgs.nixlore.dev>
In-Reply-To: <514226@nixpkgs.nixlore.dev>
References: <514226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514226/commits/ecf55714fe2a863e378d360a50664c6c0bcd4135
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/lib/sources.nix b/lib/sources.nix
index 230512bbaa77..43bc2ab2dbe3 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -311,7 +311,13 @@ let
           fileName = path + "/${file}";
           packedRefsName = path + "/packed-refs";
           absolutePath =
-            base: path: if lib.hasPrefix "/" path then path else toString (/. + "${base}/${path}");
+            base: path:
+            if lib.hasPrefix "/" path then
+              path
+            else if lib.hasPrefix "/" base then
+              "${base}/${path}"
+            else
+              "/${base}/${path}";
         in
         if
           pathIsRegularFile path
