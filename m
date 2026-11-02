From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/55] mercurial: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:28 +0000
Message-ID: <582104.patch.84cabba5b055@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/84cabba5b055321f07bbebc066f600512199d762
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mercurial/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/mercurial/package.nix b/pkgs/by-name/me/mercurial/package.nix
index 75ee125eb8d1..7138e56f4941 100644
--- a/pkgs/by-name/me/mercurial/package.nix
+++ b/pkgs/by-name/me/mercurial/package.nix
@@ -186,9 +186,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
             {
               inherit (mercurial) src;
 
-              SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt"; # needed for git
               MERCURIAL_BASE = mercurial;
               nativeBuildInputs = [
+                cacert
                 python
                 unzip
                 which
