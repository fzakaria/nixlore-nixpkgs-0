From: "Vivek Revankar" <vivek@master-hax.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joshuto: fix build
Date: Tue, 10 Nov 2026 07:48:05 +0000
Message-ID: <585976.patch.4a202c1625f1@nixpkgs.nixlore.dev>
In-Reply-To: <585976@nixpkgs.nixlore.dev>
References: <585976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585976/commits/4a202c1625f12b9f72c218beec6e9c46e25b5396
X-GitHub-Login: master-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joshuto/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/jo/joshuto/package.nix b/pkgs/by-name/jo/joshuto/package.nix
index ea66024582b2..1883d9fdce3d 100644
--- a/pkgs/by-name/jo/joshuto/package.nix
+++ b/pkgs/by-name/jo/joshuto/package.nix
@@ -21,6 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  # Opt out of forced system libs: libgit2-sys 0.16 (via shadow-rs) needs libgit2 1.7,
+  # nixpkgs has 1.9. TODO: remove on next release, upstream already bumped libgit2-sys.
+  dontCargoUseSystemLibs = true;
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd joshuto \
       --bash <($out/bin/joshuto completions bash) \
