From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sudo-rs: add sudoedit symlinks
Date: Tue, 26 Aug 2025 08:38:46 +0000
Message-ID: <437055.patch.ea9cd38249fd@nixpkgs.nixlore.dev>
In-Reply-To: <437055@nixpkgs.nixlore.dev>
References: <437055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437055/commits/ea9cd38249fd53d4058cf7610ac34fbd916adb5d
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sudo-rs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/su/sudo-rs/package.nix b/pkgs/by-name/su/sudo-rs/package.nix
index 835d75de3b3f..a4193931ed0e 100644
--- a/pkgs/by-name/su/sudo-rs/package.nix
+++ b/pkgs/by-name/su/sudo-rs/package.nix
@@ -38,6 +38,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ln -vs $(basename "$man_fn") "$man_fn_fixed"
       installManPage "$man_fn_fixed"
     done
+
+    ln -s $out/share/man/man8/{sudo,sudoedit}.8.gz
+    ln -s $out/bin/{sudo,sudoedit}
   '';
 
   checkFlags = map (t: "--skip=${t}") [
