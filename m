From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/38] fetchdocker: set CA cert bundle
Date: Wed, 06 May 2026 22:23:03 +0000
Message-ID: <517462.patch.0b553a5797dc@nixpkgs.nixlore.dev>
In-Reply-To: <517462@nixpkgs.nixlore.dev>
References: <517462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517462/commits/0b553a5797dc7f8fd2fd02eb1c445ebadbc54525
X-GitHub-Login: riz0id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchdocker/generic-fetcher.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/fetchdocker/generic-fetcher.nix b/pkgs/build-support/fetchdocker/generic-fetcher.nix
index f0157f58dd72..69fd43393417 100644
--- a/pkgs/build-support/fetchdocker/generic-fetcher.nix
+++ b/pkgs/build-support/fetchdocker/generic-fetcher.nix
@@ -3,6 +3,7 @@
   lib,
   haskellPackages,
   writeText,
+  cacert,
   gawk,
   staticCredentialsFile,
 }:
@@ -97,5 +98,7 @@ stdenv.mkDerivation {
     "DOCKER_TOKEN"
   ];
 
+  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+
   inherit registry dockerCredentialsFile;
 }
