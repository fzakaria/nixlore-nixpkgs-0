From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] muon: fix update script
Date: Mon, 05 Oct 2026 14:24:29 +0000
Message-ID: <570533.patch.7f0713dcc044@nixpkgs.nixlore.dev>
In-Reply-To: <570533@nixpkgs.nixlore.dev>
References: <570533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570533/commits/7f0713dcc044d9e2f11158f1fbfdf840f134ed57
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muon/update.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mu/muon/update.nix b/pkgs/by-name/mu/muon/update.nix
index e870efce07c1..0f0598dbbbae 100644
--- a/pkgs/by-name/mu/muon/update.nix
+++ b/pkgs/by-name/mu/muon/update.nix
@@ -24,12 +24,12 @@ lib.getExe (writeShellApplication {
       --version-key=version \
       --source-key=srcsAttrs.muon-src
     update-source-version "muon" \
-      "$(curl -s "$REPO/blob/$MUON_VERSION/subprojects/meson-docs.wrap" | grep -oP "revision = \K.+$")" \
-      --version-key=srcsAttrs.meson-docs.rev \
+      --ignore-same-version \
+      --rev="$(curl -s "$REPO/blob/$MUON_VERSION/subprojects/meson-docs.wrap" | grep -oP "revision = \K.+$")" \
       --source-key=srcsAttrs.meson-docs
     update-source-version "muon" \
-      "$(curl -s "$REPO/blob/$MUON_VERSION/subprojects/meson-tests.wrap" | grep -oP "revision = \K.+$")" \
-      --version-key=srcsAttrs.meson-tests.rev \
+      --ignore-same-version \
+      --rev="$(curl -s "$REPO/blob/$MUON_VERSION/subprojects/meson-tests.wrap" | grep -oP "revision = \K.+$")" \
       --source-key=srcsAttrs.meson-tests
   '';
 })
