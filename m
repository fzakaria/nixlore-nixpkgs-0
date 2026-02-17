From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vortex: flag unsupported native Linux functionality
Date: Tue, 17 Feb 2026 10:24:06 +0000
Message-ID: <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
In-Reply-To: <491344@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344/commits/9b8eb7a6e6d4a0739f823e604a69ecdd8a64ac3f
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (GPT-6.1 Sol)
---
 pkgs/by-name/vo/vortex/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
index 46db045fd337..0ff2eeaf985a 100644
--- a/pkgs/by-name/vo/vortex/package.nix
+++ b/pkgs/by-name/vo/vortex/package.nix
@@ -383,8 +383,12 @@ stdenv.mkDerivation (finalAttrs: {
       caniko
       MattSturgeon
     ];
+    problems.broken = {
+      message = "Upstream does not currently support the native Linux build; several core features are unavailable.";
+      urls = [ "https://github.com/NixOS/nixpkgs/pull/491344#issuecomment-6001514698" ];
+    };
     longDescription = ''
-      Vortex's native Linux build is considered experimental upstream.
+      Vortex's native Linux build is not currently supported upstream.
       Several core features available in the Windows build are not yet available on Linux.
       ArcTool and QuickBMS integrations are omitted because upstream does not provide versioned artifacts for their bundled Windows executables.
     '';
