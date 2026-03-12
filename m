From: "YutaUra" <yuuta3594@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gati: init at 0.5.0 -> 0.8.0
Date: Thu, 12 Mar 2026 04:31:54 +0000
Message-ID: <499145.patch.d76232072893@nixpkgs.nixlore.dev>
In-Reply-To: <499145@nixpkgs.nixlore.dev>
References: <499145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499145/commits/d76232072893ac46d58a5c28452ed1c3304119bc
X-GitHub-Login: YutaUra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Address review feedback:
- Use env.RUSTONIG_SYSTEM_LIBONIG instead of bare attribute
- Remove article "A" from description per nixpkgs convention
- Bump version from 0.5.0 to 0.8.0
---
 pkgs/by-name/ga/gati/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ga/gati/package.nix b/pkgs/by-name/ga/gati/package.nix
index 5db5e3d41c64..5687534c1e98 100644
--- a/pkgs/by-name/ga/gati/package.nix
+++ b/pkgs/by-name/ga/gati/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gati";
-  version = "0.5.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "YutaUra";
     repo = "gati";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0zuu3bewFQ2ArlLxBRS6JMJPCyqZCOd/R+vCo9ZahvA=";
+    hash = "sha256-Pp/yWZvGJq0t0HmKBbNKydBBv30aqqMO/DVp1lTrXXg=";
   };
 
-  cargoHash = "sha256-uEukQsY57ZtShJhor4856zw+9lmBDkPn2kl6mjsBxIM=";
+  cargoHash = "sha256-lHgxkelhRXYbYWdtwgYzgi9IYOD9VjKnXYtu+UKXzPI=";
 
   nativeBuildInputs = [
     pkg-config
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ oniguruma ];
 
-  RUSTONIG_SYSTEM_LIBONIG = 1;
+  env.RUSTONIG_SYSTEM_LIBONIG = 1;
 
   # cli_clipboard requires a display server, unavailable in the sandbox
   checkFlags = [ "--skip=app::tests::export_sets_flash_message_on_success" ];
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "A terminal tool for reviewing code, not writing it";
+    description = "Terminal tool for reviewing code, not writing it";
     homepage = "https://github.com/YutaUra/gati";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yutaura ];
