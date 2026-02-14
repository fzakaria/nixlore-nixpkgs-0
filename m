From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonic-server: fix build with GCC 15
Date: Sat, 14 Feb 2026 00:22:59 +0000
Message-ID: <490266.patch.c5c0df266c0f@nixpkgs.nixlore.dev>
In-Reply-To: <490266@nixpkgs.nixlore.dev>
References: <490266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490266/commits/c5c0df266c0f3632c3ed1de387ee480a508cc5f3
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonic-server/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/so/sonic-server/package.nix b/pkgs/by-name/so/sonic-server/package.nix
index 033a0c8a393a..4d9b11092b64 100644
--- a/pkgs/by-name/so/sonic-server/package.nix
+++ b/pkgs/by-name/so/sonic-server/package.nix
@@ -31,6 +31,10 @@ rustPlatform.buildRustPackage rec {
       --replace-fail "./config.cfg" "$out/etc/sonic/config.cfg"
   '';
 
+  # Fix GCC 15 compatibility
+  # error: unknown type name 'uint32_t'
+  env.CXXFLAGS = "-include cstdint";
+
   postInstall = ''
     install -Dm444 -t $out/etc/sonic config.cfg
     install -Dm444 -t $out/lib/systemd/system debian/sonic.service
