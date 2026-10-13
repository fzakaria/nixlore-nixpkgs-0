From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sentry-cli: fix tests on macOS 27
Date: Tue, 13 Oct 2026 02:51:00 +0000
Message-ID: <573457.patch.dc83d8166a77@nixpkgs.nixlore.dev>
In-Reply-To: <573457@nixpkgs.nixlore.dev>
References: <573457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573457/commits/dc83d8166a77dedddf9e7e8061420cd8827c5363
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sentry-cli/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/se/sentry-cli/package.nix b/pkgs/by-name/se/sentry-cli/package.nix
index 04ae9f6a8bb3..942bc45df0cd 100644
--- a/pkgs/by-name/se/sentry-cli/package.nix
+++ b/pkgs/by-name/se/sentry-cli/package.nix
@@ -57,6 +57,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   checkFlags = [
     "--skip=integration::send_metric::command_send_metric"
     "--skip=integration::update::command_update"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Asset catalog parsing is disabled on macOS 27, but these tests require it.
+    # Upstream declined to fix this because this CLI is being deprecated:
+    # https://github.com/getsentry/sentry-cli/issues/3422
+    "--skip=commands::build::upload::tests::test_xcarchive_upload_includes_parsed_assets"
+    "--skip=commands::build::upload::tests::test_ipa_upload_includes_parsed_assets"
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
