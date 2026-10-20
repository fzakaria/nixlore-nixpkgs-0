From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libepoxy: enable strictDeps
Date: Tue, 20 Oct 2026 10:49:03 +0000
Message-ID: <576334.patch.8859ea33c566@nixpkgs.nixlore.dev>
In-Reply-To: <576334@nixpkgs.nixlore.dev>
References: <576334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576334/commits/8859ea33c566dfb124be908507b92ea61d2421df
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libepoxy/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libepoxy/package.nix b/pkgs/by-name/li/libepoxy/package.nix
index 5d3c8acf681a..4ef0d300904b 100644
--- a/pkgs/by-name/li/libepoxy/package.nix
+++ b/pkgs/by-name/li/libepoxy/package.nix
@@ -62,6 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
       libx11
     ];
 
+  strictDeps = true;
+
   mesonFlags = [
     "-Degl=${lib.boolToYesNo (x11Support && !stdenv.hostPlatform.isDarwin)}"
     "-Dglx=${lib.boolToYesNo x11Support}"
