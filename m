From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] findutils: enable strictDeps
Date: Sun, 02 Aug 2026 21:16:16 +0000
Message-ID: <548570.patch.4f61d6c8e996@nixpkgs.nixlore.dev>
In-Reply-To: <548570@nixpkgs.nixlore.dev>
References: <548570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548570/commits/4f61d6c8e9967e36f853348b930254f74f02ab3b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/findutils/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/findutils/default.nix b/pkgs/tools/misc/findutils/default.nix
index 5e2d0fbe6f3c..366d5f3431d3 100644
--- a/pkgs/tools/misc/findutils/default.nix
+++ b/pkgs/tools/misc/findutils/default.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
   buildInputs = [ coreutils ]; # bin/updatedb script needs to call sort
 
+  strictDeps = true;
+
   # Since glibc-2.25 the i686 tests hang reliably right after test-sleep.
   doCheck =
     !stdenv.hostPlatform.isDarwin
