From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/roundcube: nginx config for max attachment size
Date: Sat, 25 Jul 2026 11:30:25 +0000
Message-ID: <545577.patch.e312d3c53cf3@nixpkgs.nixlore.dev>
In-Reply-To: <545577@nixpkgs.nixlore.dev>
References: <545577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545577/commits/e312d3c53cf35eab1beae33a374b41562dcf2d85
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #506235

Not sure if I mistested this in #51304 or something changed
in the mean time. Moving it to `location./` is not sufficient.
---
 nixos/modules/services/mail/roundcube.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
index 2f3a977ce923..6a1712af58da 100644
--- a/nixos/modules/services/mail/roundcube.nix
+++ b/nixos/modules/services/mail/roundcube.nix
@@ -199,10 +199,11 @@ in
               fastcgi_param PATH_INFO $fastcgi_path_info;
               fastcgi_split_path_info ^(.+\.php)(/.+)$;
               include ${config.services.nginx.package}/conf/fastcgi.conf;
-
-              client_max_body_size ${toString cfg.maxAttachmentSize};
             '';
           };
+          extraConfig = ''
+            client_max_body_size ${toString cfg.maxAttachmentSize};
+          '';
         };
       };
     };
