From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postfix: allow path values in main.cf
Date: Sun, 09 Nov 2025 19:06:37 +0000
Message-ID: <460121.patch.c4a3db606ee0@nixpkgs.nixlore.dev>
In-Reply-To: <460121@nixpkgs.nixlore.dev>
References: <460121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460121/commits/c4a3db606ee082f53b761b52bbfc14415eda3363
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful for passing a tls_config_file for example.
---
 nixos/modules/services/mail/postfix.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index bdfc53c83767..86b9223eb604 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -522,6 +522,7 @@ in
                 nullOr (oneOf [
                   bool
                   int
+                  path
                   str
                   (listOf str)
                 ])
