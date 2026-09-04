From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] job-security: drop
Date: Fri, 04 Sep 2026 08:56:21 +0000
Message-ID: <559808.patch.04cca7d68c64@nixpkgs.nixlore.dev>
In-Reply-To: <559808@nixpkgs.nixlore.dev>
References: <559808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559808/commits/04cca7d68c6481ea48137e99e4a61e8380304d60
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream archived it after Nushell added native job control: https://github.com/yshui/job-security
---
 pkgs/by-name/jo/job-security/package.nix | 33 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/by-name/jo/job-security/package.nix

diff --git a/pkgs/by-name/jo/job-security/package.nix b/pkgs/by-name/jo/job-security/package.nix
deleted file mode 100644
index 36cd44bf7f44..000000000000
--- a/pkgs/by-name/jo/job-security/package.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage {
-  pname = "job-security";
-  version = "0-unstable-2024-04-07";
-
-  src = fetchFromGitHub {
-    owner = "yshui";
-    repo = "job-security";
-    rev = "9b621cb0be437c709e398d31934b864a09d2a1d5";
-    hash = "sha256-KPnLVKz10SuVcG0CCFWxWnjhf9gHHPCRZw6AW9/gAmk=";
-  };
-
-  cargoHash = "sha256-g+n0C8tkEuixbRo48cMOYPXcYt+Ur1TP6fFTYlI4fVg=";
-
-  meta = {
-    description = "Job control from anywhere";
-    homepage = "https://github.com/yshui/job-security";
-    license = with lib.licenses; [
-      asl20
-      mit
-      mpl20
-    ];
-    maintainers = with lib.maintainers; [ fgaz ];
-    mainProgram = "jobs";
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 82cf65aa5c34..dadedca983da 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1211,6 +1211,7 @@ mapAliases {
   jing = jing-trang; # Added 2025-09-18
   jitsi = throw "'jitsi' has been removed as it relies on gtk2 libraries"; # Added 2026-07-24
   jmtpfs = throw "'jmtpfs' has been removed, as it is unmaintained"; # Added 2026-06-06
+  job-security = throw "'job-security' has been removed. Nushell now provides native job control."; # Added 2026-09-04
   joplin = joplin-cli; # Added 2025-11-03
   jscoverage = throw "jscoverage has been removed, as it was broken"; # Added 2025-08-25
   jsduck = throw "jsduck has been removed, as it was broken and unmaintained upstream."; # Added 2025-12-02
