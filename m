From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perkeep: fix checks on darwin
Date: Sun, 15 Nov 2026 16:37:04 +0000
Message-ID: <588658.patch.5bf1887962cd@nixpkgs.nixlore.dev>
In-Reply-To: <588658@nixpkgs.nixlore.dev>
References: <588658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588658/commits/5bf1887962cd3a78dd85d0a68298c1e5ae24ad14
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perkeep/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pe/perkeep/package.nix b/pkgs/by-name/pe/perkeep/package.nix
index 7d90b64c6d81..f90f5ccb818d 100644
--- a/pkgs/by-name/pe/perkeep/package.nix
+++ b/pkgs/by-name/pe/perkeep/package.nix
@@ -31,6 +31,8 @@ buildGoModule (finalAttrs: {
     "cmd/pk-mount"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Way of storing, syncing, sharing, modelling and backing up content (née Camlistore)";
     homepage = "https://perkeep.org";
