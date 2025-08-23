From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.tqdm-multiprocess: disable updateScript
Date: Sat, 23 Aug 2025 01:39:43 +0000
Message-ID: <436040.patch.f31fad47e812@nixpkgs.nixlore.dev>
In-Reply-To: <436040@nixpkgs.nixlore.dev>
References: <436040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436040/commits/f31fad47e8127344f99bafdb6f5be92362bfad9f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default updater fails, and it's hard or impossible to implement an
updater. Not worth the effort.
---
 pkgs/development/python-modules/tqdm-multiprocess/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/tqdm-multiprocess/default.nix b/pkgs/development/python-modules/tqdm-multiprocess/default.nix
index 812a694078d0..e01b5cc0fa0f 100644
--- a/pkgs/development/python-modules/tqdm-multiprocess/default.nix
+++ b/pkgs/development/python-modules/tqdm-multiprocess/default.nix
@@ -32,6 +32,9 @@ buildPythonPackage {
     "tqdm_multiprocess"
   ];
 
+  # pypi is broken; github has no tags; the package haven't seen updates for years
+  passthru.updateScript = null;
+
   meta = {
     description = "Support multiple worker processes, each with multiple tqdm progress bars, displaying them cleanly through the main process";
     homepage = "https://github.com/EleutherAI/tqdm-multiprocess";
