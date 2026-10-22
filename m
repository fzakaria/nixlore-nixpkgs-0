From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kind2: drop
Date: Thu, 22 Oct 2026 17:10:27 +0000
Message-ID: <577455.patch.5024398e4889@nixpkgs.nixlore.dev>
In-Reply-To: <577455@nixpkgs.nixlore.dev>
References: <577455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577455/commits/5024398e488904e00b58f9fe817f8dc9a61dd565
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kind2/package.nix | 35 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/ki/kind2/package.nix

diff --git a/pkgs/by-name/ki/kind2/package.nix b/pkgs/by-name/ki/kind2/package.nix
deleted file mode 100644
index ae643a3a6ed7..000000000000
--- a/pkgs/by-name/ki/kind2/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchCrate,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "kind2";
-  version = "0.3.10";
-
-  src = fetchCrate {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-X2sjfYrSSym289jDJV3hNmcwyQCMnrabmGCUKD5wfdY=";
-  };
-
-  cargoHash = "sha256-G6UW8m/6D+hgRRceMPYFI+k4D7Ui6sDUDzI5IVWvVyc=";
-
-  postPatch = ''
-    substituteInPlace src/main.rs \
-      --replace-fail "#![feature(panic_info_message)]" ""
-    substituteInPlace src/main.rs \
-      --replace-fail "e.message().unwrap()" "e.payload()"
-  '';
-
-  # requires nightly features
-  env.RUSTC_BOOTSTRAP = true;
-
-  meta = {
-    description = "Functional programming language and proof assistant";
-    mainProgram = "kind2";
-    homepage = "https://github.com/higherorderco/kind";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c26d8f45c984..fad27555e8d1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1301,6 +1301,7 @@ mapAliases {
   khd = throw "'khd' has been removed as it has been pulled upstream"; # Added 2025-12-18
   khoj = throw "khoj has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-11
   kilocode-cli = warnAlias "'kilocode-cli' has been renamed to/replaced by 'kilo'" kilo; # Added 2026-04-30
+  kind2 = throw "'kind2' has been removed since it is no longer maintained upstream. Consider using 'bend' instead"; # Added 2026-10-22
   kio-fuse = throw "'kio-fuse' has been removed, as Plasma 5 has reached end of life. Use 'kdePackages.kio-fuse' for Plasma 6."; # Added 2026-05-01
   kmplayer = throw "'kmplayer' has been removed, as it is unmaintained upstream"; # Added 2025-08-30
   knot-resolver = warnAlias "'knot-resolver' is currently aliased to 'knot-resolver_5'. This will change with the knot-resolver 6 being declared as stable. Please explicitly use the 'knot-resolver_5' or 'knot-resolver_6' package until then." knot-resolver_5; # Added 2025-11-30
