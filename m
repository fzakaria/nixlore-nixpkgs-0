From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wapm: drop
Date: Fri, 30 Oct 2026 02:29:02 +0000
Message-ID: <580778.patch.95914c276e43@nixpkgs.nixlore.dev>
In-Reply-To: <580778@nixpkgs.nixlore.dev>
References: <580778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580778/commits/95914c276e43ce4636816818ae7cbe6f4f3c33f3
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wapm/package.nix | 39 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/wa/wapm/package.nix

diff --git a/pkgs/by-name/wa/wapm/package.nix b/pkgs/by-name/wa/wapm/package.nix
deleted file mode 100644
index a12b3ccb34c7..000000000000
--- a/pkgs/by-name/wa/wapm/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  perl,
-  libiconv,
-  openssl,
-  rustPlatform,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "wapm-cli";
-  version = "0.5.9";
-
-  src = fetchFromGitHub {
-    owner = "wasmerio";
-    repo = "wapm-cli";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-T7YEe8xg5iwI/npisW0m+6FLi+eaAQVgYNe6TvMlhAs=";
-  };
-
-  cargoHash = "sha256-GW5/1/RsS5jn6DoR+wGpwNzUW+nN45cxpE85XbnXqso=";
-
-  nativeBuildInputs = [ perl ];
-
-  buildInputs = [
-    libiconv
-    openssl
-  ];
-
-  doCheck = false;
-
-  meta = {
-    description = "Package manager for WebAssembly modules";
-    mainProgram = "wapm";
-    homepage = "https://docs.wasmer.io/ecosystem/wapm";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.lucperkins ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 556338ec82dd..507a42ab903a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2836,6 +2836,7 @@ mapAliases {
   waitron = throw "'waitron' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
   wakatime = throw "'wakatime' has been renamed to/replaced by 'wakatime-cli'"; # Converted to throw 2025-10-27
   waon = throw "'waon' has been removed as it was unmaintained upstream and depended on the deprecated GTK 2 engine"; # Added 2026-08-13
+  wapm = throw "'wapm' has been removed as it was unmaintained upstream as wapm was integrated into wasmer. Consider using 'wasmer' instead."; # Added 2026-10-30
   wapp = throw "'wapp' has been renamed to/replaced by 'tclPackages.wapp'"; # Converted to throw 2025-10-27
   warmux = throw "'warmux' has been removed as it is unmaintained and broken"; # Added 2025-11-03
   warp-plus = throw "'warp-plus' has been removed as it is unmaintained and broken"; # Added 2026-07-05
