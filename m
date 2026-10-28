From: "MoeLeak" <i@leak.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sunshine: fix evaluation warnings after avahi settings move
Date: Wed, 28 Oct 2026 13:50:34 +0000
Message-ID: <580063.patch.75b26757da94@nixpkgs.nixlore.dev>
In-Reply-To: <580063@nixpkgs.nixlore.dev>
References: <580063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580063/commits/75b26757da94a29a0fc185eceeee66499c7406df
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.avahi.publish.enable` and `services.avahi.publish.userServices`
became obsolete when the avahi module was migrated to `settings` in
#521552, so every configuration enabling `services.sunshine` emits two
evaluation warnings.

Set the replacement options directly instead, keeping them overridable
with `mkDefault` as before. The effective avahi publish settings are
unchanged (`disable-publishing = false`,
`disable-user-service-publishing = false`, `publish-addresses = true`)
and `nixosTests.sunshine` evaluates to the same derivation.

Assisted-by: pi 1.3.0 (qwen3.8-flash-next-unsloth-ud-q4_k_xl)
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
 
