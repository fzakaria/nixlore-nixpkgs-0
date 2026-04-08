From: "Michael Brusegard" <56915010+michaelbrusegard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netbird: fix login service false-positive status match
Date: Wed, 08 Apr 2026 23:49:11 +0000
Message-ID: <508113.patch.423459f70f0d@nixpkgs.nixlore.dev>
In-Reply-To: <508113@nixpkgs.nixlore.dev>
References: <508113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508113/commits/423459f70f0df8ea286d2de96cef7c47e3c7beb9
X-GitHub-Login: michaelbrusegard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The login service's until loop greps for 'Connected|NeedsLogin' in the
output of 'netbird status' to detect when the daemon is ready for login.
However, 'Peers count: 0/0 Connected' matches 'Connected' before the
management connection is established, causing the loop to exit
immediately.
The subsequent NeedsLogin check then fails, so the setup key is never
sent.
Fix by matching 'Management: Connected' instead of bare 'Connected',
which only appears on the management status line.
---
 nixos/modules/services/networking/netbird.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index a718daaf9514..3fb5639757f1 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -780,7 +780,7 @@ in
                 refresh_status
                 <"$status_file" sed 's/^/STATUS:PRE-CONNECT : /g'
 
-                until refresh_status && <"$status_file" grep --quiet 'Connected\|NeedsLogin' ; do
+                until refresh_status && <"$status_file" grep --quiet 'Management: Connected\|NeedsLogin' ; do
                   sleep 1
                 done
                 <"$status_file" sed 's/^/STATUS:POST-CONNECT: /g'
