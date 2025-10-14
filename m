From: =?utf-8?q?Michal_Koutensk=C3=BD?= <michal@koutensky.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/gonic: make non-default cache writable
Date: Tue, 14 Oct 2025 10:17:02 +0000
Message-ID: <451920.patch.8c0f2d94254f@nixpkgs.nixlore.dev>
In-Reply-To: <451920@nixpkgs.nixlore.dev>
References: <451920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451920/commits/8c0f2d94254f713ef9b8c53b7d8d37b21bd00edb
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/gonic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/audio/gonic.nix b/nixos/modules/services/audio/gonic.nix
index 8a6bdebcb9f8..5ed639fb8a75 100644
--- a/nixos/modules/services/audio/gonic.nix
+++ b/nixos/modules/services/audio/gonic.nix
@@ -73,6 +73,7 @@ in
         BindPaths = [
           cfg.settings.playlists-path
           cfg.settings.podcast-path
+          cfg.settings.cache-path
         ];
         BindReadOnlyPaths = [
           # gonic can access scrobbling services
