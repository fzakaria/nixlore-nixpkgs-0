From: "LuisReis" <tech@lewiks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/avahi: revert disable-publishing options to .conf's defaults
Date: Thu, 19 Nov 2026 16:00:49 +0000
Message-ID: <590507.patch.ffe10bdb9a7c@nixpkgs.nixlore.dev>
In-Reply-To: <590507@nixpkgs.nixlore.dev>
References: <590507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590507/commits/ffe10bdb9a7c0b36e98deeea37d1bb9c0e7c47fa
X-GitHub-Login: LewiksR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a user, I expect the default state of a module to reflect its man pages unless it would make sense otherwise. `man 5 avahi-daemon.conf` shows both disable-publishing options as defaulting to 'no' (false). Users already need to set `services.avahi.enable = true` to have this service, disabling publishing should be an exception, not the default.
---
 nixos/modules/services/networking/avahi-daemon.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
index e2cf429c860b..f11a5a1b123a 100644
--- a/nixos/modules/services/networking/avahi-daemon.nix
+++ b/nixos/modules/services/networking/avahi-daemon.nix
@@ -285,13 +285,13 @@ in
           publish = {
             disable-publishing = lib.mkOption {
               type = lib.types.bool;
-              default = true;
+              default = false;
               description = "Whether to disable publishing in general.";
             };
 
             disable-user-service-publishing = lib.mkOption {
               type = lib.types.bool;
-              default = true;
+              default = false;
               description = "Whether to disable publishing user services.";
             };
 
