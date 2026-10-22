From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codeberg-pages: drop
Date: Thu, 22 Oct 2026 16:27:45 +0000
Message-ID: <577442.patch.6528eb8793dd@nixpkgs.nixlore.dev>
In-Reply-To: <577442@nixpkgs.nixlore.dev>
References: <577442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577442/commits/6528eb8793ddd9b1acdb06c6ec15a785dd469537
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is unmaintained and is thus effectively unmaintained. Is
real-world usage (at Codeberg, for example), it has been replaced by
git-pages [0].

[0] https://git-pages.org/

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 doc/release-notes/rl-2611.section.md       |  2 +
 pkgs/by-name/co/codeberg-pages/package.nix | 51 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 3 files changed, 3 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/by-name/co/codeberg-pages/package.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index b2c14b70a5c1..cd1e79d133fb 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -248,6 +248,8 @@
     Users who must continue using ingress-nginx will now need to manually provide the rke2-images-ingress-nginx tarball.
   - Future Removal: The ingress-nginx chart will not receive any additional updates and will be completely removed in v1.37 for community users.
 
+- `codeberg-pages` package was dropped, as upstream has ceased development and is unmaintained.
+
 - `betterdisplay` was updated from version 4.3.4 to 5.x. BetterDisplay v5 [requires macOS 26.3 or later](https://betterdisplay.pro/guide/licensing/v5-upgrade-faq/#compatibility).
 
 - `replaceVarsWith` now enables `strictDeps` and `__structuredAttrs` and passing these attributes to the function is no longer allowed.
diff --git a/pkgs/by-name/co/codeberg-pages/package.nix b/pkgs/by-name/co/codeberg-pages/package.nix
deleted file mode 100644
index 542b77a6909f..000000000000
--- a/pkgs/by-name/co/codeberg-pages/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  fetchFromCodeberg,
-  buildGoModule,
-  nix-update-script,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "codeberg-pages";
-  version = "6.4";
-
-  src = fetchFromCodeberg {
-    owner = "Codeberg";
-    repo = "pages-server";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-xNsob0fW6SaqVKBIgRFj0YZUymHKWWfWZ5UqGkHWOmA=";
-  };
-
-  vendorHash = "sha256-nSFUBIO3ssnwVHcjHRgUWjIK+swZP9PEJOTwM7esIgo=";
-
-  postPatch = ''
-    # disable httptest
-    rm server/handler/handler_test.go
-  '';
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X"
-    "codeberg.org/codeberg/pages/server/version.Version=${finalAttrs.version}"
-  ];
-
-  tags = [
-    "sqlite"
-    "sqlite_unlock_notify"
-    "netgo"
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    mainProgram = "pages";
-    maintainers = with lib.maintainers; [
-      christoph-heiss
-    ];
-    license = lib.licenses.eupl12;
-    homepage = "https://codeberg.org/Codeberg/pages-server";
-    description = "Static websites hosting from Gitea repositories";
-    changelog = "https://codeberg.org/Codeberg/pages-server/releases/tag/v${finalAttrs.version}";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 71e40dafdfb8..97454ac1675f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -602,6 +602,7 @@ mapAliases {
   code-browser-gtk2 = throw "'code-browser-gtk2' has been removed, as it was broken since 22.11"; # Added 2025-08-22
   code-browser-gtk = throw "'code-browser-gtk' has been removed, as it was broken since 22.11"; # Added 2025-08-22
   code-browser-qt = throw "'code-browser-qt' has been removed, as it was broken since 22.11"; # Added 2025-08-22
+  codeberg-pages = throw "'codeberg-pages' has been removed as upstream ceased development and is unmaintained"; # Added 2026-10-22
   CoinMP = throw "'CoinMP' has been renamed to/replaced by 'coinmp'"; # Converted to throw 2025-10-27
   collada2gltf = throw "collada2gltf has been removed from Nixpkgs, as it has been unmaintained upstream for 5 years and does not build with supported GCC versions"; # Added 2025-08-08
   colloid-kde = throw "'colloid-kde' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
