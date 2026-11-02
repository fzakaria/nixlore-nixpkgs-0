From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/55] oxide-rs: use cacert setup hook
Date: Mon, 02 Nov 2026 06:19:56 +0000
Message-ID: <582104.patch.960f272fdbbc@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/960f272fdbbcfb85eca7d661ecf71415c2f6e18d
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxide-rs/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/ox/oxide-rs/package.nix b/pkgs/by-name/ox/oxide-rs/package.nix
index d27ce456b66a..211d2395babb 100644
--- a/pkgs/by-name/ox/oxide-rs/package.nix
+++ b/pkgs/by-name/ox/oxide-rs/package.nix
@@ -29,11 +29,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeCheckInputs = [ cacert ];
 
-  # rust library: reqwest panicks without a bundle present
-  preCheck = ''
-    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
-  '';
-
   checkFlags = [
     # skip since output check includes git commit hash
     "--skip=cmd_version::version_success"
