From: "Gerg-L" <GregLeyda@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parrot: remove
Date: Sun, 29 Mar 2026 13:07:44 +0000
Message-ID: <504683.patch.6e9e5f1a348d@nixpkgs.nixlore.dev>
In-Reply-To: <504683@nixpkgs.nixlore.dev>
References: <504683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504683/commits/6e9e5f1a348df13601f9b587419730dee8bffb95
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parrot/package.nix | 59 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 59 deletions(-)
 delete mode 100644 pkgs/by-name/pa/parrot/package.nix

diff --git a/pkgs/by-name/pa/parrot/package.nix b/pkgs/by-name/pa/parrot/package.nix
deleted file mode 100644
index cfffc021713f..000000000000
--- a/pkgs/by-name/pa/parrot/package.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  cmake,
-  ffmpeg,
-  libopus,
-  makeBinaryWrapper,
-  unstableGitUpdater,
-  openssl,
-  pkg-config,
-  yt-dlp,
-}:
-rustPlatform.buildRustPackage {
-  pname = "parrot";
-  version = "1.6.0-unstable-2024-07-12";
-
-  src = fetchFromGitHub {
-    owner = "aquelemiguel";
-    repo = "parrot";
-    rev = "a6c1e88a1e360d46a91bc536985db87af72245b3";
-    hash = "sha256-to1SVLzw2l06cqsVOopk9KH2UyGgJ4CwWagHxaDrf4Y=";
-  };
-
-  cargoHash = "sha256-be/gGKCd8/VgcjzhyMKDl5TzAuavm1rPNYBm8RLTP90=";
-
-  nativeBuildInputs = [
-    cmake
-    makeBinaryWrapper
-    pkg-config
-  ];
-
-  buildInputs = [
-    libopus
-    openssl
-  ];
-
-  postInstall = ''
-    wrapProgram $out/bin/parrot \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          ffmpeg
-          yt-dlp
-        ]
-      }
-  '';
-
-  passthru.updateScript = unstableGitUpdater {
-    tagPrefix = "v";
-  };
-
-  meta = {
-    description = "Hassle-free Discord music bot";
-    homepage = "https://github.com/aquelemiguel/parrot";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ gerg-l ];
-    mainProgram = "parrot";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 88c5ee8d483b..4236d87f6367 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1536,6 +1536,7 @@ mapAliases {
   paper-plane = throw "'paper-plane' has been removed as it is unmaintained upstream and depends on vulnerable tdlib version."; # Added 2026-02-26
   paperless-ng = throw "'paperless-ng' has been renamed to/replaced by 'paperless-ngx'"; # Converted to throw 2025-10-27
   parcellite = throw "'parcellite' was remove due to lack of maintenance and relying on gtk2"; # Added 2025-10-03
+  parrot = throw "'parrot' was remove due to being unmaintained upstream"; # Added 2026-03-29
   patchelfStable = throw "'patchelfStable' has been renamed to/replaced by 'patchelf'"; # Converted to throw 2025-10-27
   path-of-building = lib.warnOnInstantiate "'path-of-building' has been replaced by 'rusty-path-of-building'" rusty-path-of-building; # Added 2025-10-30
   paup = throw "'paup' has been renamed to/replaced by 'paup-cli'"; # Converted to throw 2025-10-27
