From: "Your Name" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] subsurface: fix bad shebang in update script
Date: Thu, 31 Jul 2025 12:11:30 +0000
Message-ID: <429829.patch.5367e6770ceb@nixpkgs.nixlore.dev>
In-Reply-To: <429829@nixpkgs.nixlore.dev>
References: <429829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429829/commits/5367e6770cebecde42c1a65cd5f9314f394c4dcb
X-GitHub-Login: livnev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/subsurface/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/subsurface/default.nix b/pkgs/applications/misc/subsurface/default.nix
index 6387913ac373..cbb9e9b1d3aa 100644
--- a/pkgs/applications/misc/subsurface/default.nix
+++ b/pkgs/applications/misc/subsurface/default.nix
@@ -167,6 +167,7 @@ stdenv.mkDerivation {
       pushd $tmpdir
       git clone -b current https://github.com/subsurface/subsurface.git
       cd subsurface
+      sed -i '1s/#!\/bin\/bash/#!\/usr\/bin\/env bash/' ./scripts/get-version.sh
       # this returns 6.0.????-local
       new_version=$(./scripts/get-version.sh | cut -d '-' -f 1)
       new_rev=$(git rev-list -1 HEAD)
