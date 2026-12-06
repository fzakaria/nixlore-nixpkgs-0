From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/public-inbox: add structured hide option
Date: Sun, 06 Dec 2026 17:34:10 +0000
Message-ID: <598385.patch.ff72eeb9183b@nixpkgs.nixlore.dev>
In-Reply-To: <598385@nixpkgs.nixlore.dev>
References: <598385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598385/commits/ff72eeb9183b30f506ffc3465d7f228b9aea0366
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/public-inbox.nix | 14 ++++++++++++++
 nixos/tests/public-inbox.nix                 |  2 +-
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
index 1ae773c35bcd..34f69e62db3b 100644
--- a/nixos/modules/services/mail/public-inbox.nix
+++ b/nixos/modules/services/mail/public-inbox.nix
@@ -184,6 +184,20 @@ in
               description = "User-visible description for the repository.";
               apply = pkgs.writeText "public-inbox-description-${name}";
             };
+            options.hide = mkOption {
+              type =
+                with types;
+                listOf (enum [
+                  "www"
+                  "manifest"
+                ]);
+              default = [ ];
+              example = [
+                "www"
+                "manifest"
+              ];
+              description = "Listings to hide the inbox from";
+            };
             options.newsgroup = mkOption {
               type = with types; nullOr str;
               default = null;
diff --git a/nixos/tests/public-inbox.nix b/nixos/tests/public-inbox.nix
index a8ea4298126d..27eac8eee4a5 100644
--- a/nixos/tests/public-inbox.nix
+++ b/nixos/tests/public-inbox.nix
@@ -94,7 +94,7 @@ in
             {
               repo2 = {
                 hide = [
-                  "imap" # FIXME: doesn't work for IMAP as of public-inbox 1.6.1
+                  # "imap" # FIXME: doesn't work for IMAP as of public-inbox 1.6.1
                   "manifest"
                   "www"
                 ];
