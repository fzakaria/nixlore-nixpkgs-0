From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kvmtool: fix invalid --vcpu-affinity being ignored
Date: Fri, 30 Oct 2026 15:18:49 +0000
Message-ID: <581013.patch.905c845680cd@nixpkgs.nixlore.dev>
In-Reply-To: <581013@nixpkgs.nixlore.dev>
References: <581013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581013/commits/905c845680cdb319d30ee8022b633339322ddecd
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
index 0bea45703a39..060d828218fd 100644
--- a/pkgs/by-name/kv/kvmtool/package.nix
+++ b/pkgs/by-name/kv/kvmtool/package.nix
@@ -33,6 +33,12 @@ stdenv.mkDerivation {
       url = "https://lore.kernel.org/kvm/20261128114931.68152-1-mikatammi@gmail.com/raw";
       hash = "sha256-KyFX1gz+n5mDG60KKfUvGjiHRpzRiimxWykLjsd34FA=";
     })
+    # Fixes an unparsable --vcpu-affinity list being ignored; drop once kvmtool has it
+    (fetchpatch {
+      name = "dont-ignore-unparsable-vcpu-affinity.patch";
+      url = "https://lore.kernel.org/kvm/20261206160122.39961-1-mikatammi@gmail.com/raw";
+      hash = "sha256-YsKwUp/UJNTSUJN4ne28MeEfaJWDq9hk98hONfO6B34=";
+    })
   ];
 
   buildInputs = lib.optionals withLibfdt [ dtc ];
