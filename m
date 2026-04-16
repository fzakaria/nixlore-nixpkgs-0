From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/acme: remove scripted webroot creation
Date: Thu, 16 Apr 2026 14:59:29 +0000
Message-ID: <510615.patch.d25d63903113@nixpkgs.nixlore.dev>
In-Reply-To: <510615@nixpkgs.nixlore.dev>
References: <510615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510615/commits/d25d63903113ef973cc627ebc63641eb9900a40b
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Situations where systemd-tmpfiles rules aren't applied but
acme-$name.service is rerun are quite unlikely, so it should be fine to
remove the mkdir completely.
---
 nixos/modules/security/acme/default.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 95f60c80867d..1d69922a4046 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -441,21 +441,6 @@ let
               chown -R ${user}:${data.group} "$fixpath"
             fi
           done
-
-          ${lib.optionalString (data.webroot != null) ''
-            # Ensure the webroot exists.
-            # Lego will fail if the webroot does not exist at all.
-            (
-              # If creating the webroot dir, make it world-readable so that the
-              # web server can access it regardless of whether the certificate
-              # is actually being generated for this web server.
-              umask 0022 \
-              && mkdir -p '${data.webroot}/.well-known/acme-challenge'
-            ) || (
-              echo 'Please ensure ${data.webroot}/.well-known/acme-challenge exists and is writable by the user ${user}.' \
-              && exit 1
-            )
-          ''}
         '';
       };
 
