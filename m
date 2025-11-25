From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/firefox: fix eval with empty overrides
Date: Tue, 25 Nov 2025 17:08:40 +0000
Message-ID: <464988.patch.b13fa7a2edbd@nixpkgs.nixlore.dev>
In-Reply-To: <464988@nixpkgs.nixlore.dev>
References: <464988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464988/commits/b13fa7a2edbdb39849f26ae4f979e9a60b91ac27
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/firefox.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
index 66e6c7afb6f8..a184aa50f74e 100644
--- a/nixos/modules/programs/firefox.nix
+++ b/nixos/modules/programs/firefox.nix
@@ -278,11 +278,11 @@ in
     environment.systemPackages = [
       (cfg.package.override (old: {
         extraPrefsFiles =
-          old.extraPrefsFiles
+          (old.extraPrefsFiles or [ ])
           ++ cfg.autoConfigFiles
           ++ [ (pkgs.writeText "firefox-autoconfig.js" cfg.autoConfig) ];
-        nativeMessagingHosts = old.nativeMessagingHosts ++ cfg.nativeMessagingHosts.packages;
-        cfg = old.cfg // cfg.wrapperConfig;
+        nativeMessagingHosts = (old.nativeMessagingHosts or [ ]) ++ cfg.nativeMessagingHosts.packages;
+        cfg = (old.cfg or { }) // cfg.wrapperConfig;
       }))
     ];
 
