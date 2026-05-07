From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aggregateModules: disable preferLocalBuild
Date: Thu, 07 May 2026 06:39:37 +0000
Message-ID: <517562.patch.6cc545b4ff9f@nixpkgs.nixlore.dev>
In-Reply-To: <517562@nixpkgs.nixlore.dev>
References: <517562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517562/commits/6cc545b4ff9fd199be4385f8fd47cec8cac7c20d
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kmod/aggregator.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kmod/aggregator.nix b/pkgs/os-specific/linux/kmod/aggregator.nix
index 153eda3a7eef..fd93261b7424 100644
--- a/pkgs/os-specific/linux/kmod/aggregator.nix
+++ b/pkgs/os-specific/linux/kmod/aggregator.nix
@@ -11,6 +11,9 @@ buildEnv {
 
   paths = modules;
 
+  # buildEnv is preferLocalBuild by default, but this is a bit less trivial, compiling C code
+  derivationArgs.preferLocalBuild = false;
+
   postBuild = ''
     source ${stdenvNoCC}/setup
 
