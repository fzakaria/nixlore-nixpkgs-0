From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pnmixer: remove 'with lib'
Date: Tue, 14 Oct 2025 09:18:56 +0000
Message-ID: <451910.patch.d44cf28a9592@nixpkgs.nixlore.dev>
In-Reply-To: <451910@nixpkgs.nixlore.dev>
References: <451910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451910/commits/d44cf28a95922338ef59445fc82dc145e9bfd7dd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pn/pnmixer/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pn/pnmixer/package.nix b/pkgs/by-name/pn/pnmixer/package.nix
index a8f50dc158bc..83299045eaf6 100644
--- a/pkgs/by-name/pn/pnmixer/package.nix
+++ b/pkgs/by-name/pn/pnmixer/package.nix
@@ -44,15 +44,15 @@ stdenv.mkDerivation (finalAttrs: {
     pcre
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/nicklan/pnmixer";
     description = "ALSA volume mixer for the system tray";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
       campadrenalin
       romildo
     ];
     mainProgram = "pnmixer";
   };
-}
+})
