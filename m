From: "Abdelrahman Abdelhafez" <hi@abdelrahman.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postfix: fix removed option's replacement instructions
Date: Tue, 21 Oct 2025 09:02:03 +0000
Message-ID: <454142.patch.6aafe72232f8@nixpkgs.nixlore.dev>
In-Reply-To: <454142@nixpkgs.nixlore.dev>
References: <454142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454142/commits/6aafe72232f8edffecd661d29b02b1e8d0c330a6
X-GitHub-Login: itsabdelrahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The replacement instructions for the removed services.postfix.extraConfig option suggests using the services.postfix.extraConfig option instead, which doesn't exist.
---
 nixos/modules/services/mail/postfix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index 9715c8645dc3..bdfc53c83767 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -1243,7 +1243,7 @@ in
       "services.postfix.relayPort was removed in favor of services.postfix.settings.main.relayhost, which now takes a list of host:port."
     )
     (lib.mkRemovedOptionModule [ "services" "postfix" "extraConfig" ]
-      "services.postfix.extraConfig was replaced by the structured freeform service.postfix.settings.main option."
+      "services.postfix.extraConfig was replaced by the structured freeform services.postfix.settings.main option."
     )
     (lib.mkRenamedOptionModule
       [ "services" "postfix" "networks" ]
