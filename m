From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnomeExtensions: update-extensions.py: format with ruff
Date: Wed, 27 May 2026 05:47:10 +0000
Message-ID: <524696.patch.4a4a6b9e3988@nixpkgs.nixlore.dev>
In-Reply-To: <524696@nixpkgs.nixlore.dev>
References: <524696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524696/commits/4a4a6b9e398845e186d502440fa5477b68b2c947
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/update-extensions.py | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
index 2d1dd106c09b..0065bd74d2b2 100755
--- a/pkgs/desktops/gnome/extensions/update-extensions.py
+++ b/pkgs/desktops/gnome/extensions/update-extensions.py
@@ -55,9 +55,7 @@ def fetch_extension_data(uuid: str, version: str) -> tuple[str, str]:
 
     # The download URLs follow this schema
     uuid = uuid.replace("@", "")
-    url: str = (
-        f"https://extensions.gnome.org/extension-data/{uuid}.v{version}.shell-extension.zip"
-    )
+    url: str = f"https://extensions.gnome.org/extension-data/{uuid}.v{version}.shell-extension.zip"
 
     # Download extension and add the zip content to nix-store
     for _ in range(0, 10):
@@ -211,7 +209,9 @@ def process_extension(extension: dict[str, Any]) -> dict[str, Any] | None:
         k: v["version"] for k, v in extension["shell_version_map"].items()
     }
     # Transform shell_version_map to be more useful for us. Also throw away unwanted versions
-    shell_version_map: dict[ShellVersion, dict[str, str]] = generate_extension_versions(shell_version_map, uuid)  # type: ignore
+    shell_version_map: dict[ShellVersion, dict[str, str]] = generate_extension_versions(
+        shell_version_map, uuid
+    )  # type: ignore
 
     # No compatible versions found
     if not shell_version_map:
@@ -263,7 +263,6 @@ def scrape_extensions_index() -> list[dict[str, Any]]:
         page += 1
         logging.info("Scraping page " + str(page))
         try:
-
             with request(
                 f"https://extensions.gnome.org/extension-query/?n_per_page=25&page={page}"
             ) as response:
