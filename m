From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidrome: Add Backup.Path to BindPaths if it exists
Date: Wed, 01 Oct 2025 08:52:14 +0000
Message-ID: <447680.patch.343b66b82410@nixpkgs.nixlore.dev>
In-Reply-To: <447680@nixpkgs.nixlore.dev>
References: <447680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447680/commits/343b66b82410bc994390333984d7dc0b9d9405a3
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 nixos/modules/services/audio/navidrome.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
index 4f40837fed63..d88a72b274e9 100644
--- a/nixos/modules/services/audio/navidrome.nix
+++ b/nixos/modules/services/audio/navidrome.nix
@@ -126,7 +126,8 @@ in
             ReadWritePaths = "";
             BindPaths =
               optional (cfg.settings ? DataFolder) cfg.settings.DataFolder
-              ++ optional (cfg.settings ? CacheFolder) cfg.settings.CacheFolder;
+              ++ optional (cfg.settings ? CacheFolder) cfg.settings.CacheFolder
+              ++ optional (cfg.settings ? Backup) cfg.settings.Backup.Path;
             BindReadOnlyPaths = [
               # navidrome uses online services to download additional album metadata / covers
               "${config.security.pki.caBundle}:/etc/ssl/certs/ca-certificates.crt"
