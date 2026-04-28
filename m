From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fishPlugins.hydro: add update script
Date: Tue, 28 Apr 2026 01:02:12 +0000
Message-ID: <514271.patch.69376d606148@nixpkgs.nixlore.dev>
In-Reply-To: <514271@nixpkgs.nixlore.dev>
References: <514271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514271/commits/69376d6061485b164a91b56d2293aa42c84dffa0
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/hydro.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/shells/fish/plugins/hydro.nix b/pkgs/shells/fish/plugins/hydro.nix
index 69573b85f1cf..955fd3ce6c3c 100644
--- a/pkgs/shells/fish/plugins/hydro.nix
+++ b/pkgs/shells/fish/plugins/hydro.nix
@@ -2,6 +2,7 @@
   lib,
   buildFishPlugin,
   fetchFromGitHub,
+  unstableGitUpdater,
 }:
 
 buildFishPlugin {
@@ -15,6 +16,8 @@ buildFishPlugin {
     hash = "sha256-8ixve1ws80q5jNdKoooL25Lk7qopVitCMVTucW490fU=";
   };
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     description = "Ultra-pure, lag-free prompt with async Git status";
     homepage = "https://github.com/jorgebucaran/hydro";
