From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wivrn: Don't run service for system users
Date: Fri, 10 Jul 2026 18:27:21 +0000
Message-ID: <540470.patch.ed30b075e905@nixpkgs.nixlore.dev>
In-Reply-To: <540470@nixpkgs.nixlore.dev>
References: <540470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540470/commits/ed30b075e905b32bc11684d17289b5aace2d645d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using sddm, the service gets started as the sddm user when
the login screen appears, then is started again as your user after login
while the other is potentially still running. This causes the server
to exit with an 'Address already in use' error in the log.

(cherry picked from commit ad583bb258230e6a9355db8dbaa985fe59ce4b8c)
---
 nixos/modules/services/video/wivrn.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
index 82f923f13b0f..82e356d419d4 100644
--- a/nixos/modules/services/video/wivrn.nix
+++ b/nixos/modules/services/video/wivrn.nix
@@ -201,6 +201,8 @@ in
           # Exec path isn't absolute, it will be resolved relative to $PATH, so we must
           # not override the value of $PATH.
           enableDefaultPath = false;
+
+          unitConfig.ConditionUser = "!@system";
           serviceConfig = (
             if cfg.highPriority then
               {
