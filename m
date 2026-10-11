From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rcshist: enable strictDeps and structuredAttrs
Date: Sun, 11 Oct 2026 16:10:19 +0000
Message-ID: <572870.patch.dfd57e20d70f@nixpkgs.nixlore.dev>
In-Reply-To: <572870@nixpkgs.nixlore.dev>
References: <572870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572870/commits/dfd57e20d70f751cf433cddaee0874c74fdd4991
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rcshist/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/rc/rcshist/package.nix b/pkgs/by-name/rc/rcshist/package.nix
index 098a9308178a..e7a5b0437636 100644
--- a/pkgs/by-name/rc/rcshist/package.nix
+++ b/pkgs/by-name/rc/rcshist/package.nix
@@ -13,6 +13,9 @@ stdenv.mkDerivation {
 
   buildInputs = lib.optional stdenv.hostPlatform.isMusl musl-fts;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "https://web.archive.org/web/20220508220019/https://invisible-island.net/datafiles/release/rcshist.tar.gz";
     sha256 = "01ab3xwgm934lxr8bm758am3vxwx4hxx7cc9prbgqj5nh30vdg1n";
