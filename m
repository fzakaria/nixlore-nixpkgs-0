From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gonzo: install built-in custom format definitions
Date: Tue, 18 Aug 2026 15:25:37 +0000
Message-ID: <553970.patch.32badf783f56@nixpkgs.nixlore.dev>
In-Reply-To: <553970@nixpkgs.nixlore.dev>
References: <553970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553970/commits/32badf783f561c25de3c7172728124202cba7425
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes them available to tools like home-manager
so they can be symlinked into a users configuration
dir under `~/.config/gonzo/formats`, as documented
https://github.com/control-theory/gonzo#custom-log-formats
---
 pkgs/by-name/go/gonzo/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/go/gonzo/package.nix b/pkgs/by-name/go/gonzo/package.nix
index c1badba6d00c..ebbcdad9bd62 100644
--- a/pkgs/by-name/go/gonzo/package.nix
+++ b/pkgs/by-name/go/gonzo/package.nix
@@ -29,6 +29,11 @@ buildGoModule (finalAttrs: {
     "-X=main.goVersion=${lib.getVersion go}"
   ];
 
+  postInstall = ''
+    mkdir -p $out/share
+    cp -r formats/ $out/share/formats
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   doInstallCheck = true;
