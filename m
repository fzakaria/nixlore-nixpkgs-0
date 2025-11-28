From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/roundcube: fix wrong error log location
Date: Fri, 28 Nov 2025 16:24:13 +0000
Message-ID: <465979.patch.5e58fb0ba5bc@nixpkgs.nixlore.dev>
In-Reply-To: <465979@nixpkgs.nixlore.dev>
References: <465979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465979/commits/5e58fb0ba5bca5c17e92843e8ba39c85d3cd1c0f
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'stderr' here means log to a file named 'stderr', and thus /stderr is
being created. This probably is intended to be /dev/stderr.
---
 nixos/modules/services/mail/roundcube.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
index 2bae14f47813..6e1b83f8d1d3 100644
--- a/nixos/modules/services/mail/roundcube.nix
+++ b/nixos/modules/services/mail/roundcube.nix
@@ -244,7 +244,7 @@ in
     services.phpfpm.pools.roundcube = {
       user = if localDB then user else "nginx";
       phpOptions = ''
-        error_log = 'stderr'
+        error_log = '/dev/stderr'
         log_errors = on
         post_max_size = ${cfg.maxAttachmentSize}
         upload_max_filesize = ${cfg.maxAttachmentSize}
