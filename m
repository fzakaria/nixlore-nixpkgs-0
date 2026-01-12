From: "Thomas Bertels" <3265870+tbertels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpc-qt: tell gitUpdater to ignore master
Date: Mon, 12 Jan 2026 12:38:22 +0000
Message-ID: <479327.patch.a9391891efc9@nixpkgs.nixlore.dev>
In-Reply-To: <479327@nixpkgs.nixlore.dev>
References: <479327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479327/commits/a9391891efc9031e9c0847d090458446b340eef0
X-GitHub-Login: tbertels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpc-qt/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpc-qt/package.nix b/pkgs/by-name/mp/mpc-qt/package.nix
index 45a35f6a5136..d1e13997f5b8 100644
--- a/pkgs/by-name/mp/mpc-qt/package.nix
+++ b/pkgs/by-name/mp/mpc-qt/package.nix
@@ -39,7 +39,10 @@ stdenv.mkDerivation (finalAttrs: {
     "-DMPCQT_VERSION=${finalAttrs.version}"
   ];
 
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+    ignoredVersions = "master";
+  };
 
   meta = {
     description = "Media Player Classic Qute Theater";
