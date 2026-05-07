From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] lib.options: inline mkOption call for mkEnableOption
Date: Thu, 07 May 2026 20:25:27 +0000
Message-ID: <517802.patch.ebdcf053974a@nixpkgs.nixlore.dev>
In-Reply-To: <517802@nixpkgs.nixlore.dev>
References: <517802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517802/commits/ebdcf053974a4d11abd9e8e64dc7d33f52fd0bcf
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index accbb56ff34a..99805cbafcfd 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -184,12 +184,18 @@ rec {
     :::
   */
   mkEnableOption =
+    let
+      type = lib.types.bool;
+    in
     name:
-    mkOption {
+    # We inline the call to mkOption for performance, since mkEnableOption is
+    # used everywhere
+    {
+      _type = "option";
       default = false;
       example = true;
       description = "Whether to enable ${name}.";
-      type = lib.types.bool;
+      inherit type;
     };
 
   /**
