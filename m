From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] patchelfUnstable: enable strictDeps
Date: Wed, 12 Aug 2026 11:37:50 +0000
Message-ID: <551840.patch.dbafff72c526@nixpkgs.nixlore.dev>
In-Reply-To: <551840@nixpkgs.nixlore.dev>
References: <551840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551840/commits/dbafff72c5268d66360ab80b0968c455ec5b5af2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/patchelf/unstable.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/misc/patchelf/unstable.nix b/pkgs/development/tools/misc/patchelf/unstable.nix
index 3c74709b71a2..05344afb3907 100644
--- a/pkgs/development/tools/misc/patchelf/unstable.nix
+++ b/pkgs/development/tools/misc/patchelf/unstable.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  strictDeps = true;
+
   doCheck = !stdenv.hostPlatform.isDarwin;
 
   passthru = {
