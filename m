From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] jetbrains.updater: use `cached_property` for `VersionFetcher.channels`
Date: Sun, 11 Oct 2026 23:16:26 +0000
Message-ID: <573006.patch.ec3c7d114664@nixpkgs.nixlore.dev>
In-Reply-To: <573006@nixpkgs.nixlore.dev>
References: <573006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573006/commits/ec3c7d114664b6759dc1745cc579587b435becc0
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jetbrains/updater/jetbrains_nix_updater/fetcher.py | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/fetcher.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/fetcher.py
index dc7c4a9ae414..75a87e87cff9 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/fetcher.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/fetcher.py
@@ -40,14 +40,10 @@ class VersionInfo:
 
 
 class VersionFetcher:
-    # Cached updates.xml content
-    _channels: dict | None = None
-
-    @property
+    @cached_property
     def channels(self) -> dict:
-        if self._channels is None:
-            self._channels = self.download_channels()
-        return self._channels
+        "updates.xml content"
+        return self.download_channels()
 
     def latest_version_info(
         self, ide: Ide, ignore_no_url_error=False
