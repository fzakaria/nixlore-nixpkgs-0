From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/gonic: remove DynamicUser
Date: Fri, 21 Nov 2025 20:03:56 +0000
Message-ID: <463848.patch.6cff5881e989@nixpkgs.nixlore.dev>
In-Reply-To: <463848@nixpkgs.nixlore.dev>
References: <463848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463848/commits/6cff5881e9897278ebc6b47bb9031ecee583cbed
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not possible to let a user hand in paths that gonic should
write to if DynamicUser is used, remove it. The service should
still be sufficiently sandboxed as using chroot and only binding
paths selectively.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 nixos/modules/services/audio/gonic.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/audio/gonic.nix b/nixos/modules/services/audio/gonic.nix
index bcfff45a86f7..da259d6957d9 100644
--- a/nixos/modules/services/audio/gonic.nix
+++ b/nixos/modules/services/audio/gonic.nix
@@ -65,7 +65,6 @@ in
             ) cfg.settings;
           in
           "${lib.getExe cfg.package} -config-path ${settingsFormat.generate "gonic" filteredSettings}";
-        DynamicUser = true;
         StateDirectory = "gonic";
         CacheDirectory = "gonic";
         WorkingDirectory = "/var/lib/gonic";
