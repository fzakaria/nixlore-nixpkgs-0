From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/55] perlPackages.POE: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:33 +0000
Message-ID: <582104.patch.6d268f8df849@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/6d268f8df849e7c259d3d13450bfe461b36ffcd9
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index fbaac092998a..d997b5b3f290 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -28978,9 +28978,6 @@ with self;
       : for sandbox builds.
       rm -f run_network_tests
 
-      : Certs are required if not running in a sandbox.
-      export SSL_CERT_FILE=${pkgs.cacert.out}/etc/ssl/certs/ca-bundle.crt
-
       : The following flag enables extra tests not normally performed.
       export RELEASE_TESTING=1
 
