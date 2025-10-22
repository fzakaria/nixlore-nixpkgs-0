From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.vscodium.wayland: Mark as broken
Date: Wed, 22 Oct 2025 23:06:50 +0000
Message-ID: <454707.patch.3603b3dd9df7@nixpkgs.nixlore.dev>
In-Reply-To: <454707@nixpkgs.nixlore.dev>
References: <454707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454707/commits/3603b3dd9df7883f359ec9f783c65aa260037e33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/vscodium.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/vscodium.nix b/nixos/tests/vscodium.nix
index 8badad20b03c..7cb0871ac9bc 100644
--- a/nixos/tests/vscodium.nix
+++ b/nixos/tests/vscodium.nix
@@ -45,6 +45,10 @@ let
           turion
         ];
 
+        # x86_64: https://github.com/NixOS/nixpkgs/pull/452801#issuecomment-3415680343
+        # aarch64: https://github.com/NixOS/nixpkgs/issues/207234
+        meta.broken = name == "wayland";
+
         enableOCR = true;
 
         testScript = ''
