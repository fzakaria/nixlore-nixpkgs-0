From: "hermes-agent" <that.temperature@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sunshine: migrate deprecated Avahi options
Date: Wed, 21 Oct 2026 13:00:04 +0000
Message-ID: <576824.patch.c0f68c81a821@nixpkgs.nixlore.dev>
In-Reply-To: <576824@nixpkgs.nixlore.dev>
References: <576824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576824/commits/c0f68c81a8211293ba1a5c68105797f7a3ee9862
X-GitHub-Login: temperaturethat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use services.avahi.settings.publish after the RFC42 migration in
NixOS/nixpkgs#521552 to avoid obsolete-option warnings when Sunshine
is enabled.

Keep mkDefault priorities and explicitly publish addresses, as previously
implied by publish.userServices = true.

Assisted-by: Hermes Agent (Nous Research), gpt-6.1-sol
---
 nixos/modules/services/networking/sunshine.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/sunshine.nix b/nixos/modules/services/networking/sunshine.nix
index 50060d314a86..3dbb30863cc0 100644
--- a/nixos/modules/services/networking/sunshine.nix
+++ b/nixos/modules/services/networking/sunshine.nix
@@ -153,9 +153,10 @@ in
 
     services.avahi = {
       enable = mkDefault true;
-      publish = {
-        enable = mkDefault true;
-        userServices = mkDefault true;
+      settings.publish = {
+        disable-publishing = mkDefault false;
+        disable-user-service-publishing = mkDefault false;
+        publish-addresses = mkDefault true;
       };
     };
 
