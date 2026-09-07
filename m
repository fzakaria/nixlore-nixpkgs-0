From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] teams-for-linux: expose electron
Date: Mon, 07 Sep 2026 16:41:46 +0000
Message-ID: <560945.patch.0641d12eff6f@nixpkgs.nixlore.dev>
In-Reply-To: <560945@nixpkgs.nixlore.dev>
References: <560945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560945/commits/0641d12eff6f2c879f17cc83b4d850b9d88352c7
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teams-for-linux/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/teams-for-linux/package.nix b/pkgs/by-name/te/teams-for-linux/package.nix
index 080163e586b9..df0cf6e53b1f 100644
--- a/pkgs/by-name/te/teams-for-linux/package.nix
+++ b/pkgs/by-name/te/teams-for-linux/package.nix
@@ -129,7 +129,10 @@ buildNpmPackage rec {
     })
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    inherit electron;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Unofficial Microsoft Teams client for Linux";
