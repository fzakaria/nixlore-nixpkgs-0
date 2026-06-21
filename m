From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lib.cli.toCommandLine: share let variables for a single optionFormat
Date: Sun, 21 Jun 2026 20:23:18 +0000
Message-ID: <534026.patch.101fd9ad1536@nixpkgs.nixlore.dev>
In-Reply-To: <534026@nixpkgs.nixlore.dev>
References: <534026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534026/commits/101fd9ad153674a222ecccd3410503d8b3877981
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/cli.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/cli.nix b/lib/cli.nix
index 37f9e270a313..94e54a672a29 100644
--- a/lib/cli.nix
+++ b/lib/cli.nix
@@ -421,7 +421,7 @@
     - `lib.cli.toCommandLineShellGNU`
   */
   toCommandLine =
-    optionFormat: attrs:
+    optionFormat:
     let
       handlePair =
         k: v:
@@ -458,5 +458,5 @@
               arg
             ];
     in
-    builtins.concatLists (lib.mapAttrsToList handlePair attrs);
+    attrs: builtins.concatLists (lib.mapAttrsToList handlePair attrs);
 }
