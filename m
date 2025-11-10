From: "er0k" <er0k@er0k.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-vault: 7.7.5 -> 7.6.5
Date: Mon, 10 Nov 2025 18:50:01 +0000
Message-ID: <460421.patch.735b827525b2@nixpkgs.nixlore.dev>
In-Reply-To: <460421@nixpkgs.nixlore.dev>
References: <460421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460421/commits/735b827525b296a13617680c367169d20ee11e51
X-GitHub-Login: er0k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a breaking change introduced in 7.7.0 on darwin platforms
using the keychain backend, as reported by @retrry. This reverts to the
last known working version, 7.6.5.
---
 pkgs/by-name/aw/aws-vault/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/aw/aws-vault/package.nix b/pkgs/by-name/aw/aws-vault/package.nix
index f571c25b9782..9ef03bb306d8 100644
--- a/pkgs/by-name/aw/aws-vault/package.nix
+++ b/pkgs/by-name/aw/aws-vault/package.nix
@@ -9,25 +9,21 @@
 }:
 buildGoModule rec {
   pname = "aws-vault";
-  version = "7.7.5";
+  version = "7.6.5";
 
   src = fetchFromGitHub {
     owner = "ByteNess";
     repo = "aws-vault";
     rev = "v${version}";
-    hash = "sha256-K91GNyvtjDO6UMU9cC+TbUdMWdXrPlKLU8u5cbEMdRA=";
+    hash = "sha256-2Z3gh4F29v04pV5hz4XEn1GZFLjXMBnbBghGKczoCBk=";
   };
 
-  proxyVendor = true;
-  vendorHash = "sha256-3AL3vjKqzjrzgPrLLwIgWpn1hRB6soTMbaRly/fvziA=";
-
+  vendorHash = "sha256-nzeNwiNiDXBO9fwMVlc09Ulj/SPzxV+vrMb70PB5N+8=";
   nativeBuildInputs = [
     installShellFiles
     makeWrapper
   ];
 
-  env.CGO_ENABLED = "0";
-
   postInstall = ''
     # make xdg-open overrideable at runtime
     # aws-vault uses https://github.com/skratchdot/open-golang/blob/master/open/open.go to open links
