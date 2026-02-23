From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mpv: use sysconfdir /etc
Date: Mon, 23 Feb 2026 22:10:53 +0000
Message-ID: <493464.patch.03282f21553c@nixpkgs.nixlore.dev>
In-Reply-To: <493464@nixpkgs.nixlore.dev>
References: <493464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493464/commits/03282f21553cabc7d0378c5e3e22cdb415793b89
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes #397333
supersedes #397410

Co-authored-by: Kevin Cox <kevincox@kevincox.ca>
---
 pkgs/by-name/mp/mpv-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix
index 52a21ac4a12e..e59d633403f8 100644
--- a/pkgs/by-name/mp/mpv-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mpv-unwrapped/package.nix
@@ -138,6 +138,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags = [
     (lib.mesonOption "default_library" "shared")
+    (lib.mesonOption "sysconfdir" "/etc")
     (lib.mesonBool "libmpv" true)
     (lib.mesonEnable "manpage-build" true)
     (lib.mesonEnable "cdda" cddaSupport)
