From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balatro: add requireFile message
Date: Wed, 10 Sep 2025 16:44:00 +0000
Message-ID: <441819.patch.6a4dc1b8d7e6@nixpkgs.nixlore.dev>
In-Reply-To: <441819@nixpkgs.nixlore.dev>
References: <441819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441819/commits/6a4dc1b8d7e6671b549c280f3e9ff285375ede56
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balatro/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
index ec56a60e8bda..c086f30c276e 100644
--- a/pkgs/by-name/ba/balatro/package.nix
+++ b/pkgs/by-name/ba/balatro/package.nix
@@ -18,6 +18,13 @@ stdenv.mkDerivation (finalAttrs: {
   src = requireFile {
     name = "Balatro-${finalAttrs.version}.exe";
     url = "https://store.steampowered.com/app/2379780/Balatro/";
+    message = ''
+      Balatro cannot be automatically downloaded. Please download
+      it from Steam, locate the Balatro.exe on disk, likely in
+      ~/.local/share/Steam/steamapps/common/Balatro/, then upload it
+      to your nix store with nix-store --add-fixed sha256 Balatro.exe.
+    '';
+
     # Use `nix --extra-experimental-features nix-command hash file --sri --type sha256` to get the correct hash
     hash = "sha256-DXX+FkrM8zEnNNSzesmHiN0V8Ljk+buLf5DE5Z3pP0c=";
   };
