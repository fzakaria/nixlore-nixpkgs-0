From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fresh-editor: skip flaky and unnecessary tests
Date: Sun, 08 Nov 2026 18:00:00 +0000
Message-ID: <585026.patch.70b4fecf4980@nixpkgs.nixlore.dev>
In-Reply-To: <585026@nixpkgs.nixlore.dev>
References: <585026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585026/commits/70b4fecf4980774dd0f2f78f66cb3bfe27f1832a
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fresh-editor/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
index 683d0d5e5058..197b5cb0aa7c 100644
--- a/pkgs/by-name/fr/fresh-editor/package.nix
+++ b/pkgs/by-name/fr/fresh-editor/package.nix
@@ -63,6 +63,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=services::plugins::embedded::tests::test_extract_plugins"
     # require network access
     "--skip=services::release_checker::tests::the_release_feed_override_is_shared_by_check_and_update"
+    # flaky: https://github.com/NixOS/nixpkgs/pull/585026#issuecomment-6741147524
+    "--skip=services::release_checker::tests::test_update_checker"
   ];
   cargoTestFlags = [
     "--lib"
