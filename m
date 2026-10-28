From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] biliup-rs: drop and add alias to biliup
Date: Wed, 28 Oct 2026 14:20:04 +0000
Message-ID: <580073.patch.46b720a9b7ff@nixpkgs.nixlore.dev>
In-Reply-To: <580073@nixpkgs.nixlore.dev>
References: <580073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580073/commits/46b720a9b7fff6d4430434ddf73a00190e0e5d79
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/biliup-rs/package.nix | 40 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/bi/biliup-rs/package.nix

diff --git a/pkgs/by-name/bi/biliup-rs/package.nix b/pkgs/by-name/bi/biliup-rs/package.nix
deleted file mode 100644
index fd55f005e6ed..000000000000
--- a/pkgs/by-name/bi/biliup-rs/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  nix-update-script,
-
-  python3,
-  sqlite,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "biliup-rs";
-  version = "0.2.4";
-
-  src = fetchFromGitHub {
-    owner = "biliup";
-    repo = "biliup-rs";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Zbl/d0LXwxHWyzfcLg+AMJrLXlXOf+aIzdNYHEvAd90=";
-  };
-
-  nativeBuildInputs = [
-    python3
-    sqlite
-  ];
-
-  cargoHash = "sha256-bSnc8xFFcWONFX35G3S75ppqA2WF/M0EB/68BR1AgWM=";
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    changelog = "https://github.com/biliup/biliup-rs/releases/tag/v${finalAttrs.version}";
-    description = "CLI tool for uploading videos to Bilibili";
-    homepage = "https://biliup.github.io/biliup-rs";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    mainProgram = "biliup";
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 15262b72f11c..dbe36fab432e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -432,6 +432,7 @@ mapAliases {
   bfc = throw "bfc has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
   bfr = throw "bfr has been removed, did not update since 2004, fails to build on gcc-15, no homepage"; # Added 2026-01-28
   biff = throw "biff has been renamed to/replaced by 'bttf'"; # Added 2026-06-04
+  biliup-rs = warnAlias "'biliup-rs' has been replaced by 'biliup'" biliup; # Added 2026-10-28
   bindle = throw "bindle has been removed since it is vulnerable to CVE-2025-62518 and upstream has been archived"; # Added 2025-10-24
   binserve = throw "'binserve' has been removed because it is unmaintained upstream."; # Added 2025-11-29
   binutilsDualAs = throw "binutilsDualAs has been removed because it was only useful on `x86_64-darwin` and also only useful for the GNAT bootstrap and also not even used for that any more and actually what on earth were you using this thing for anyway?"; # Added 2026-06-27
