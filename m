From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wechat: fix update script and opt out of auto-update
Date: Tue, 17 Nov 2026 05:20:24 +0000
Message-ID: <589331.patch.73103b3db5df@nixpkgs.nixlore.dev>
In-Reply-To: <589331@nixpkgs.nixlore.dev>
References: <589331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589331/commits/73103b3db5dfb34d0fabfcae59d6ed9bdf4c629c
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Opt out of nixpkgs-update since Linux and Darwin release independently and nixpkgs-update only checks x86_64-linux version
- Handle missing/placeholder hashes and add --force in update.py, and skip Wayback re-archiving when content hash is unchanged despite omitted x-cos-* HEAD headers
- Guard against missing or empty x-cos-* upstream attributes in linux.nix netrcPhase

Assisted-by: Pi (Gemini 4 Hydrogen)
---
 pkgs/by-name/we/wechat/linux.nix   |  6 +--
 pkgs/by-name/we/wechat/package.nix |  1 +
 pkgs/by-name/we/wechat/update.py   | 66 +++++++++++++++++++++++++-----
 3 files changed, 60 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/we/wechat/linux.nix b/pkgs/by-name/we/wechat/linux.nix
index 5901879f0e12..856890a0a097 100644
--- a/pkgs/by-name/we/wechat/linux.nix
+++ b/pkgs/by-name/we/wechat/linux.nix
@@ -64,10 +64,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       touch netrc
 
       url=${lib.escapeShellArg finalAttrs.passthru.source.upstream.url}
-      crc=${lib.escapeShellArg finalAttrs.passthru.source.upstream."x-cos-hash-crc64ecma"}
-      ver=${lib.escapeShellArg finalAttrs.passthru.source.upstream."x-cos-version-id"}
+      crc=${lib.escapeShellArg (finalAttrs.passthru.source.upstream."x-cos-hash-crc64ecma" or "")}
+      ver=${lib.escapeShellArg (finalAttrs.passthru.source.upstream."x-cos-version-id" or "")}
 
-      if actual=$(curl -fsSIL -o /dev/null -w '%header{x-cos-hash-crc64ecma}:%header{x-cos-version-id}' "$url") && [[ "$actual" == "$crc:$ver" ]]; then
+      if [[ -n "$crc" && -n "$ver" ]] && actual=$(curl -fsSIL -o /dev/null -w '%header{x-cos-hash-crc64ecma}:%header{x-cos-version-id}' "$url") && [[ "$actual" == "$crc:$ver" ]]; then
         urls=("$url")
       fi
     '';
diff --git a/pkgs/by-name/we/wechat/package.nix b/pkgs/by-name/we/wechat/package.nix
index fa849672f35f..d81d4d752572 100644
--- a/pkgs/by-name/we/wechat/package.nix
+++ b/pkgs/by-name/we/wechat/package.nix
@@ -55,6 +55,7 @@ let
 
   passthru = finalAttrs: {
     sources = lib.importJSON ./sources.json;
+    # nixpkgs-update: no auto update
     updateScript = ./update.py;
     source =
       finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system}
diff --git a/pkgs/by-name/we/wechat/update.py b/pkgs/by-name/we/wechat/update.py
index ef3a0e546b3b..f5f3bfdc8826 100755
--- a/pkgs/by-name/we/wechat/update.py
+++ b/pkgs/by-name/we/wechat/update.py
@@ -261,7 +261,7 @@ def save_to_wayback(url: str) -> str:
     return format_wayback_url(saved_url)
 
 
-def update_darwin(sources: dict) -> bool:
+def update_darwin(sources: dict, *, force: bool = False) -> bool:
     platform = "aarch64-darwin"
     log(f"[{platform}] Fetching update configuration: {UPDATE_CONFIG_URL}")
     macupdate_url = macupdate_package_url(fetch(UPDATE_CONFIG_URL))
@@ -282,9 +282,13 @@ def update_darwin(sources: dict) -> bool:
     log(f"[{platform}] DMG URL: {dmg_url}")
 
     current = sources.get(platform, {})
+    current_hash = current.get("src", {}).get("hash")
     if (
-        current.get("version") == full_version
+        not force
+        and current.get("version") == full_version
         and current.get("src", {}).get("url") == dmg_url
+        and current_hash
+        and current_hash != "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
     ):
         log(f"[{platform}] Already up to date.")
         return False
@@ -295,24 +299,31 @@ def update_darwin(sources: dict) -> bool:
         download(dmg_url, tmp_dmg)
         hash_value = hash_file(tmp_dmg)
 
-    sources[platform] = {
+    new_entry = {
         "version": full_version,
         "src": {
             "url": dmg_url,
             "hash": hash_value,
         },
     }
+    if current == new_entry:
+        log(f"[{platform}] Already up to date.")
+        return False
+
+    sources[platform] = new_entry
     log(f"[{platform}] Updated to {full_version} ({hash_value})")
     return True
 
 
-def update_linux(platform: str, sources: dict) -> bool:
+def update_linux(platform: str, sources: dict, *, force: bool = False) -> bool:
     url = LINUX_URLS[platform]
 
     log(f"[{platform}] Checking upstream headers: {url}")
     headers = fetch_head_headers(url)
 
     current = sources.get(platform, {})
+    current_src = current.get("src", {})
+    current_hash = current_src.get("hash")
     current_upstream = current.get("upstream", {})
 
     crc = headers.get("x-cos-hash-crc64ecma")
@@ -327,7 +338,14 @@ def update_linux(platform: str, sources: dict) -> bool:
     else:
         is_unchanged = False
 
-    if current.get("src", {}).get("url") and current.get("version") and is_unchanged:
+    if (
+        not force
+        and current_src.get("url")
+        and current.get("version")
+        and current_hash
+        and current_hash != "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
+        and is_unchanged
+    ):
         log(
             f"[{platform}] Upstream binary unchanged (CRC64: {crc}). Already up to date."
         )
@@ -348,9 +366,31 @@ def update_linux(platform: str, sources: dict) -> bool:
         log(f"[{platform}] Computing hash...")
         hash_value = hash_file(package_path)
 
-    log(f"[{platform}] Archiving to Wayback Machine...")
-    archived_url = save_to_wayback(url)
-    log(f"[{platform}] Archived URL: {archived_url}")
+    # Some CDN edges omit x-cos-* HEAD headers; verify content hash before re-archiving
+    # so unchanged binaries keep their existing upstream metadata.
+    if (
+        current.get("version") == version
+        and current_src.get("url")
+        and current_hash == hash_value
+    ):
+        log(
+            f"[{platform}] Upstream binary unchanged (hash: {hash_value}). Already up to date."
+        )
+        return False
+
+    if (
+        current.get("version") == version
+        and current_src.get("url")
+        and (
+            not current_hash
+            or current_hash == "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
+        )
+    ):
+        archived_url = current_src["url"]
+    else:
+        log(f"[{platform}] Archiving to Wayback Machine...")
+        archived_url = save_to_wayback(url)
+        log(f"[{platform}] Archived URL: {archived_url}")
 
     sources[platform] = {
         "version": version,
@@ -383,6 +423,12 @@ def main() -> None:
         default="all",
         help="Platforms to update",
     )
+    parser.add_argument(
+        "--force",
+        "-f",
+        action="store_true",
+        help="Force re-download and recompute hashes",
+    )
     parser.add_argument(
         "--sources-json",
         type=Path,
@@ -407,10 +453,10 @@ def main() -> None:
 
     for target in targets:
         if target == "aarch64-darwin":
-            if update_darwin(sources):
+            if update_darwin(sources, force=args.force):
                 changed = True
         else:
-            if update_linux(target, sources):
+            if update_linux(target, sources, force=args.force):
                 changed = True
 
     if changed:
