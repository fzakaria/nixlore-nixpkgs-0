From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/cosmic-greeter: create `/run/cosmic-greeter` directory
Date: Sun, 05 Oct 2025 13:07:45 +0000
Message-ID: <448844.patch.ffca8e56c591@nixpkgs.nixlore.dev>
In-Reply-To: <448844@nixpkgs.nixlore.dev>
References: <448844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448844/commits/ffca8e56c591d776433a726a3ed64bad22893db6
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also uses the right home mode for `cosmic-greeter` user
---
 nixos/modules/services/display-managers/cosmic-greeter.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
index 35b772ff55ba..43e7e1a23a23 100644
--- a/nixos/modules/services/display-managers/cosmic-greeter.nix
+++ b/nixos/modules/services/display-managers/cosmic-greeter.nix
@@ -55,12 +55,19 @@ in
       };
     };
 
+    systemd.tmpfiles.settings.cosmic-greeter."/run/cosmic-greeter".d = {
+      group = "cosmic-greeter";
+      mode = "0755";
+      user = "cosmic-greeter";
+    };
+
     # The greeter user is hardcoded in `cosmic-greeter`
     users.groups.cosmic-greeter = { };
     users.users.cosmic-greeter = {
       description = "COSMIC login greeter user";
       isSystemUser = true;
       home = "/var/lib/cosmic-greeter";
+      homeMode = "0750";
       createHome = true;
       group = "cosmic-greeter";
     };
