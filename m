From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/cosmic-greeter: add video group to user
Date: Sun, 05 Oct 2025 13:07:46 +0000
Message-ID: <448844.patch.08e84f651286@nixpkgs.nixlore.dev>
In-Reply-To: <448844@nixpkgs.nixlore.dev>
References: <448844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448844/commits/08e84f651286a472e24748d6acc9a29c3801247d
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change aligns the NixOS module with the permissions configured by the upstream project.
---
 nixos/modules/services/display-managers/cosmic-greeter.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
index 43e7e1a23a23..8886a4766e4e 100644
--- a/nixos/modules/services/display-managers/cosmic-greeter.nix
+++ b/nixos/modules/services/display-managers/cosmic-greeter.nix
@@ -70,6 +70,7 @@ in
       homeMode = "0750";
       createHome = true;
       group = "cosmic-greeter";
+      extraGroups = [ "video" ];
     };
     # Required for authentication
     security.pam.services.cosmic-greeter = { };
