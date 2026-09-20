From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gvisor: exclude package preBuild from Go vendor derivation
Date: Sun, 20 Sep 2026 16:33:59 +0000
Message-ID: <565284.patch.faa907cba14e@nixpkgs.nixlore.dev>
In-Reply-To: <565284@nixpkgs.nixlore.dev>
References: <565284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565284/commits/faa907cba14e108e133fb13c5edf1e76094a12ed
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gv/gvisor/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
index b3f6973fe11b..2adac49144c2 100644
--- a/pkgs/by-name/gv/gvisor/package.nix
+++ b/pkgs/by-name/gv/gvisor/package.nix
@@ -68,6 +68,9 @@ buildGoModule {
   # before the main build. Doing this at build time (instead of with a static
   # patch) keeps the package updateable by the update bot.
   overrideModAttrs = oldAttrs: {
+    # The main package's preBuild assumes vendor/ already exists. In the
+    # module derivation it runs before `go mod vendor`, so disable it there.
+    preBuild = "";
     postPatch = (oldAttrs.postPatch or "") + ''
       export GOCACHE=$TMPDIR/go-cache
       export GOPATH=$TMPDIR/go
