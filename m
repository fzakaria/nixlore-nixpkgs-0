From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/51] paperclip: use packaged OpenSSH through the runtime path
Date: Sat, 26 Sep 2026 21:00:44 +0000
Message-ID: <567242.patch.ebbe656e2684@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/ebbe656e2684669a56828e50b4163e03f3c64b6f
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperclip/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index 95e24797c81c..2ffd2b2daa18 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -96,11 +96,6 @@ let
       postgresql
       vips
     ];
-    postPatch = ''
-      substituteInPlace server/src/services/railway-ssh.ts \
-        --replace-fail '"/usr/bin/ssh-keygen"' '"${openssh}/bin/ssh-keygen"' \
-        --replace-fail '"/usr/bin/ssh"' '"${openssh}/bin/ssh"'
-    '';
     pnpmInstallFlags = [ "--shamefully-hoist" ];
     pnpmWorkspaces = [
       "paperclipai..."
