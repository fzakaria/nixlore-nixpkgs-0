From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kvmtool: fix messages cut off with musl
Date: Fri, 30 Oct 2026 15:18:48 +0000
Message-ID: <581013.patch.0021eafeda45@nixpkgs.nixlore.dev>
In-Reply-To: <581013@nixpkgs.nixlore.dev>
References: <581013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581013/commits/0021eafeda45d09f7c58bffde7c2d18cd1327653
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.2)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/by-name/kv/kvmtool/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/kv/kvmtool/package.nix b/pkgs/by-name/kv/kvmtool/package.nix
index e6c2a936cd29..0bea45703a39 100644
--- a/pkgs/by-name/kv/kvmtool/package.nix
+++ b/pkgs/by-name/kv/kvmtool/package.nix
@@ -27,6 +27,12 @@ stdenv.mkDerivation {
       url = "https://lore.kernel.org/kvm/20261130220543.70217-1-mikatammi@gmail.com/raw";
       hash = "sha256-cKLOYXuXKiwtN9fPKf64kTgYxM7jmpLtErz2XzdMSfw=";
     })
+    # Fixes messages cut off with musl, whose printf rejects %Lu; drop once kvmtool has it
+    (fetchpatch {
+      name = "use-llu-instead-of-Lu.patch";
+      url = "https://lore.kernel.org/kvm/20261128114931.68152-1-mikatammi@gmail.com/raw";
+      hash = "sha256-KyFX1gz+n5mDG60KKfUvGjiHRpzRiimxWykLjsd34FA=";
+    })
   ];
 
   buildInputs = lib.optionals withLibfdt [ dtc ];
