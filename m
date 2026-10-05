From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] darktable: disable installCheckPhase
Date: Mon, 05 Oct 2026 22:35:53 +0000
Message-ID: <570649.patch.5939c8921d56@nixpkgs.nixlore.dev>
In-Reply-To: <570649@nixpkgs.nixlore.dev>
References: <570649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570649/commits/5939c8921d564a129d760974e91a81501739157c
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

versionCheckHook hangs on Darwin for an unknown reason.
---
 pkgs/by-name/da/darktable/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index 0fba12a7aa29..a4d1a968a6e2 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -210,10 +210,12 @@ stdenv.mkDerivation rec {
     patchShebangs ./tools/generate_styles_string.sh
   '';
 
+  # darktable hangs in versionCheckHook on darwin for an unknown reason, use darktable-cli instead
+  # (possibly related to accessing /var/empty/.config/darktable, but writableTmpDirAsHomeHook did not help as of v5.6.2
+  doInstallCheck = !stdenv.hostPlatform.isDarwin;
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
-  doInstallCheck = true;
 
   passthru.updateScript = gitUpdater {
     rev-prefix = "release-";
