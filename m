From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/strongswan-swanctl: update options for strongswan 6.1.0
Date: Mon, 07 Sep 2026 13:43:04 +0000
Message-ID: <560892.patch.4fd3acb4f816@nixpkgs.nixlore.dev>
In-Reply-To: <560892@nixpkgs.nixlore.dev>
References: <560892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560892/commits/4fd3acb4f816dd419da2ff799932b83db1340294
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md         | 2 ++
 .../networking/strongswan-swanctl/swanctl-params.nix      | 8 ++++----
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 71d52633731c..64b680244698 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -154,6 +154,8 @@
 
 - `services.pid-fan-controller` no longer provides deep configuration rewriting and adheres now fully to RFC42.
 
+- `strongSwan` has been updated to 6.1.0, which defaults to only accepts IKEv2 connections as responder.
+
 - The `extraArgs` and `check` arguments to `nixos/lib/eval-config.nix` (and therefore to `lib.nixosSystem`) have been removed after being deprecated with a warning since 2021. Passing them is now an evaluation error. Instead of `extraArgs`, set `config._module.args`; instead of `check = false`, set `config._module.check = false`. The `extraArgs` attribute on the resulting configuration has been removed as well.
 
 - Rustical migrates from `settings.http.host` and `settings.http.port` to `settings.http.bind` to support UNIX domain sockets as well as TCP sockets in one setting.
diff --git a/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix b/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix
index 4ceac71e94d6..07b7fa0176b8 100644
--- a/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix
+++ b/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix
@@ -79,13 +79,13 @@ in
     mkAttrsOfParams
       {
 
-        version = mkIntParam 0 ''
+        version = mkIntParam 2 ''
           IKE major version to use for connection.
 
           - 1 uses IKEv1 aka ISAKMP,
-          - 2 uses IKEv2.
-          - A connection using the default of 0 accepts both IKEv1 and IKEv2 as
-            responder, and initiates the connection actively with IKEv2.
+          - 2 uses IKEv2 (the default).
+          - A connection using 0 accepts both IKEv1 and IKEv2 as responder,
+            and initiates the connection actively with IKEv2.
         '';
 
         local_addrs = mkCommaSepListParam [ ] ''
