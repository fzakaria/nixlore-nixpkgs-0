From: "FlashOnFire_" <flashonfire@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxicloud: remove target-cpu=native flag to make builds more portable
Date: Fri, 05 Jun 2026 20:52:47 +0000
Message-ID: <528574.patch.8dea11636de1@nixpkgs.nixlore.dev>
In-Reply-To: <528574@nixpkgs.nixlore.dev>
References: <528574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528574/commits/8dea11636de12461aea44d8618bf479da14bb4dc
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Darkone Linux <darkone@darkone.yt>
---
 pkgs/by-name/ox/oxicloud/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ox/oxicloud/package.nix b/pkgs/by-name/ox/oxicloud/package.nix
index fe82bef6610e..d2a5d566400f 100644
--- a/pkgs/by-name/ox/oxicloud/package.nix
+++ b/pkgs/by-name/ox/oxicloud/package.nix
@@ -29,6 +29,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoBuildFlags = [ "--bin=oxicloud" ];
 
+  postPatch = ''
+    # Upstream pins `target-cpu=native`, making the binary non-portable
+    # (breaks the binary cache). Build for the generic baseline instead.
+    rm -f .cargo/config.toml
+  '';
+
   postInstall = ''
     mkdir -p $out/share/oxicloud
     cp -r static-dist $out/share/oxicloud/static
