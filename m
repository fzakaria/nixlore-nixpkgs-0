From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] dra-cla: drop
Date: Mon, 25 May 2026 08:24:58 +0000
Message-ID: <523922.patch.4ed622b336c1@nixpkgs.nixlore.dev>
In-Reply-To: <523922@nixpkgs.nixlore.dev>
References: <523922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523922/commits/4ed622b336c19252ca2571c5d9117c355b04ab0a
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

old repo: https://github.com/CoolnsX/dra-cla
dmca: https://github.com/github/dmca/blob/master/2026/03/2026-03-12-dramacool.md
---
 pkgs/by-name/dr/dra-cla/package.nix | 60 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 60 deletions(-)
 delete mode 100644 pkgs/by-name/dr/dra-cla/package.nix

diff --git a/pkgs/by-name/dr/dra-cla/package.nix b/pkgs/by-name/dr/dra-cla/package.nix
deleted file mode 100644
index b8848870ccf9..000000000000
--- a/pkgs/by-name/dr/dra-cla/package.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  makeWrapper,
-  gnugrep,
-  gnused,
-  curl,
-  mpv,
-  aria2,
-  ffmpeg,
-  fzf,
-  openssl,
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "dra-cla";
-  version = "3.0.5";
-
-  src = fetchFromGitHub {
-    owner = "CoolnsX";
-    repo = "dra-cla";
-    # upstream is not tagging releases
-    rev = "68e9868354bd9fefa72dbe1e7991bc1f6d184aa2";
-    hash = "sha256-CF9XSbkhTrfNE6iR6Q/VWA8x0eDxRKy0Bz0YUuOEEt4=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 dra-cla $out/bin/dra-cla
-
-    wrapProgram $out/bin/dra-cla \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          gnugrep
-          gnused
-          curl
-          mpv
-          aria2
-          ffmpeg
-          fzf
-          openssl
-        ]
-      }
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://github.com/CoolnsX/dra-cla";
-    description = "Cli tool to browse and play korean drama, chinese drama";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ idlip ];
-    platforms = lib.platforms.unix;
-    mainProgram = "dra-cla";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b25210bc88a6..0f08f2132383 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -771,6 +771,7 @@ mapAliases {
   dotnetfx40 = throw "'dotnetfx40' has been removed because it was unmaintained in Nixpkgs"; # Added 2026-01-27
   dotty = throw "'dotty' has been renamed to/replaced by 'scala_3'"; # Converted to throw 2025-10-27
   dovecot_fts_xapian = throw "'dovecot_fts_xapian' has been removed because it was unmaintained in Nixpkgs. Consider using dovecot-fts-flatcurve instead"; # Added 2025-08-16
+  dra-cla = throw "'dra-cla' has been removed due to its GitHub [repo being taken down](https://github.com/github/dmca/blob/master/2026/03/2026-03-12-dramacool.md)"; # Added 2026-05-25
   dragmap = throw "'dragmap' doesn't build with latest glibc anymore and upstream repo is archived"; # Added 2026-09-03
   drone-runner-exec = throw "'drone-runner-exec' has been removed as it was deprecated and archived upstream."; # Added 2026-07-20
   dsd = throw "dsd has been removed, as it was broken and lack of upstream maintenance"; # Added 2025-08-25
