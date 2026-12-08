From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkGoDerivation: install LICENSE file
Date: Tue, 08 Dec 2026 13:13:28 +0000
Message-ID: <599238.patch.2897412f0d0e@nixpkgs.nixlore.dev>
In-Reply-To: <599238@nixpkgs.nixlore.dev>
References: <599238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599238/commits/2897412f0d0e9a727aa074ab19cb01a116426fc0
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for downstream apps like go-license. Also just a good practice in general.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/development/compilers/go/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
index 3dfc314404ce..22a78cd7e48f 100644
--- a/pkgs/development/compilers/go/generic.nix
+++ b/pkgs/development/compilers/go/generic.nix
@@ -170,7 +170,7 @@ lib.extendMkDerivation {
       installPhase = ''
         runHook preInstall
         mkdir -p $out/share/go
-        cp -a bin pkg src lib misc api doc go.env VERSION $out/share/go
+        cp -a bin pkg src lib misc api doc go.env VERSION LICENSE $out/share/go
         mkdir -p $out/bin
         ln -s $out/share/go/bin/* $out/bin
         runHook postInstall
