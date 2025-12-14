From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] speechd: ensure to use the same option has given arguments
Date: Sun, 14 Dec 2025 17:35:06 +0000
Message-ID: <470797.patch.e96fca22db96@nixpkgs.nixlore.dev>
In-Reply-To: <470797@nixpkgs.nixlore.dev>
References: <470797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470797/commits/e96fca22db96f088b3469d6c1d87add08982cb9c
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speechd/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
index 6f6f8a381cc4..5d1cd4845315 100644
--- a/pkgs/by-name/sp/speechd/package.nix
+++ b/pkgs/by-name/sp/speechd/package.nix
@@ -120,7 +120,15 @@ stdenv.mkDerivation (finalAttrs: {
     [
       "--sysconfdir=/etc"
       # Audio method falls back from left to right.
-      "--with-default-audio-method=\"libao,pulse,pipewire,alsa,oss\""
+      ''--with-default-audio-method="${
+        lib.concatStringsSep "," (
+          lib.optional withLibao "libao"
+          ++ lib.optional withPulse "pulse"
+          ++ lib.optional withAlsa "alsa"
+          ++ lib.optional withPipewire "pipewire"
+          ++ lib.optional withOss "oss"
+        )
+      }"''
       "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
       "--with-systemduserunitdir=${placeholder "out"}/lib/systemd/user"
       (withFeature withPulse "pulse")
