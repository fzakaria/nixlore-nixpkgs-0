From: "Simon Gardling" <titaniumtown@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! add set -x to installCheckPhase
Date: Wed, 12 Nov 2025 16:59:38 +0000
Message-ID: <460981.patch.267b031d77db@nixpkgs.nixlore.dev>
In-Reply-To: <460981@nixpkgs.nixlore.dev>
References: <460981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460981/commits/267b031d77db7cc49101b5b4a217f36be572d109
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jm/jmeter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/jm/jmeter/package.nix b/pkgs/by-name/jm/jmeter/package.nix
index 79cd9c61c04a..e9f8fe19e9a4 100644
--- a/pkgs/by-name/jm/jmeter/package.nix
+++ b/pkgs/by-name/jm/jmeter/package.nix
@@ -108,6 +108,8 @@ stdenv.mkDerivation (finalAttrs: {
   installCheckPhase = ''
     runHook preInstallCheck
 
+    set -x
+
     # Test basic functionality
     $out/bin/jmeter --version 2>&1 | grep -q "${finalAttrs.version}"
 
