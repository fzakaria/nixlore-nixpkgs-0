From: "GiggleSquid" <jack.connors@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gridcoin-research: fix GCC 15 build
Date: Sun, 01 Feb 2026 11:54:21 +0000
Message-ID: <485908.patch.db5da97f1b56@nixpkgs.nixlore.dev>
In-Reply-To: <485908@nixpkgs.nixlore.dev>
References: <485908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485908/commits/db5da97f1b564e472782bf5ed3e7450dae1744f2
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/gridcoin-research/default.nix             | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/blockchains/gridcoin-research/default.nix b/pkgs/applications/blockchains/gridcoin-research/default.nix
index ba5a14a53845..405fec25f840 100644
--- a/pkgs/applications/blockchains/gridcoin-research/default.nix
+++ b/pkgs/applications/blockchains/gridcoin-research/default.nix
@@ -16,6 +16,7 @@
   libtool,
   miniupnpc,
   hexdump,
+  fetchpatch2,
 }:
 
 stdenv.mkDerivation rec {
@@ -29,6 +30,13 @@ stdenv.mkDerivation rec {
     hash = "sha256-nupZB4nNbitpf5EBCNy0e+ovjayAszup/r7qxbxA5jI=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/gridcoin-community/Gridcoin-Research/commit/bab91e95ca8c83f06dcc505e6b3f8b44dc6d50d4.patch";
+      sha256 = "sha256-GzurVlR7Tk3pmQfgO9WtHXjX6xHqNzdYqOdbJND7MpA=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     wrapQtAppsHook
