From: "Matthias Ahouansou" <matthias@ahouansou.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rmpc: install desktop file
Date: Sun, 01 Feb 2026 21:06:31 +0000
Message-ID: <486031.patch.4604280a7b83@nixpkgs.nixlore.dev>
In-Reply-To: <486031@nixpkgs.nixlore.dev>
References: <486031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486031/commits/4604280a7b835672a48ab2f4fe4a952309f1c5b2
X-GitHub-Login: Kladki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmpc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rm/rmpc/package.nix b/pkgs/by-name/rm/rmpc/package.nix
index acc40374943d..bdee2c82a2de 100644
--- a/pkgs/by-name/rm/rmpc/package.nix
+++ b/pkgs/by-name/rm/rmpc/package.nix
@@ -38,6 +38,8 @@ rustPlatform.buildRustPackage rec {
       --bash target/completions/rmpc.bash \
       --fish target/completions/rmpc.fish \
       --zsh target/completions/_rmpc
+
+    install -m 444 -D assets/rmpc.desktop $out/share/applications/rmpc.desktop
   '';
 
   meta = {
