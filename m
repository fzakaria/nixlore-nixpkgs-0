From: "Scott Stephens" <stephens.js@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] nixos/tpm2: use redirection instead of cat
Date: Thu, 04 Sep 2025 21:31:13 +0000
Message-ID: <440251.patch.94976dee91ea@nixpkgs.nixlore.dev>
In-Reply-To: <440251@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251/commits/94976dee91ea62ca38c21fcda357af54b3565454
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Philip Taron <philip.taron@gmail.com>
---
 nixos/modules/security/tpm2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
index ca7dd967a531..c69f903923b7 100644
--- a/nixos/modules/security/tpm2.nix
+++ b/nixos/modules/security/tpm2.nix
@@ -307,7 +307,7 @@ in
 
                 # if file exists, read old hash
                 if [ -f $hashFile ]; then
-                  oldHash=$(cat $hashFile)
+                  oldHash="$(< $hashFile)"
                 else
                   oldHash=""
                 fi
