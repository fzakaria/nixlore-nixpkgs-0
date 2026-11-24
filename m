From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libseccomp: enable strictDeps
Date: Tue, 24 Nov 2026 12:23:18 +0000
Message-ID: <592547.patch.041031f2134a@nixpkgs.nixlore.dev>
In-Reply-To: <592547@nixpkgs.nixlore.dev>
References: <592547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592547/commits/041031f2134afae893e7cd57c1f00e32385b931f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libseccomp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libseccomp/package.nix b/pkgs/by-name/li/libseccomp/package.nix
index 79b8b8eecbb3..5e223f38778a 100644
--- a/pkgs/by-name/li/libseccomp/package.nix
+++ b/pkgs/by-name/li/libseccomp/package.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ gperf ];
   buildInputs = [ getopt ];
 
+  strictDeps = true;
+
   postPatch = ''
     patchShebangs .
   '';
