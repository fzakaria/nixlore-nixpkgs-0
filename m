From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddcutil-service: install all targets
Date: Wed, 24 Jun 2026 12:25:45 +0000
Message-ID: <534920.patch.4b3726de4bbc@nixpkgs.nixlore.dev>
In-Reply-To: <534920@nixpkgs.nixlore.dev>
References: <534920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534920/commits/4b3726de4bbcf19bcdea71f074ab85fcf8143f8d
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddcutil-service/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/dd/ddcutil-service/package.nix b/pkgs/by-name/dd/ddcutil-service/package.nix
index 0eb2febe4aee..26f16b039fc9 100644
--- a/pkgs/by-name/dd/ddcutil-service/package.nix
+++ b/pkgs/by-name/dd/ddcutil-service/package.nix
@@ -31,6 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
     ddcutil
   ];
 
+  # Also installs ddcutil-client, which is built by default
+  installTargets = "install-all";
+
   makeFlags = [
     "PREFIX=${placeholder "out"}"
   ];
