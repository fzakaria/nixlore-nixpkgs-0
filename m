From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] klystrack: Make embedded date reproducible
Date: Tue, 02 Sep 2025 09:53:21 +0000
Message-ID: <439485.patch.836cf3d9f47b@nixpkgs.nixlore.dev>
In-Reply-To: <439485@nixpkgs.nixlore.dev>
References: <439485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439485/commits/836cf3d9f47be14e541047d65b23eddb608dbd44
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klystrack/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/kl/klystrack/package.nix b/pkgs/by-name/kl/klystrack/package.nix
index f2d7e84479e5..99ffd257649b 100644
--- a/pkgs/by-name/kl/klystrack/package.nix
+++ b/pkgs/by-name/kl/klystrack/package.nix
@@ -21,9 +21,13 @@ stdenv.mkDerivation rec {
   };
 
   # https://github.com/kometbomb/klystrack/commit/6dac9eb5e75801ce4dec1d8b339f78e3df2f54bc fixes build but doesn't apply as-is, just patch in the flag
+  # Make embedded date reproducible
   postPatch = ''
     substituteInPlace Makefile \
       --replace-fail '-DUSESDL_IMAGE' '-DUSESDL_IMAGE -DUSESDL_RWOPS'
+
+    substituteInPlace Makefile klystron/Makefile \
+      --replace-fail 'date' 'date --date @$(SOURCE_DATE_EPOCH)'
   '';
 
   buildInputs = [
