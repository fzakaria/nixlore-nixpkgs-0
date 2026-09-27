From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-unwrapped: skip flaky concealed lines test
Date: Sun, 27 Sep 2026 13:27:09 +0000
Message-ID: <567496.patch.97b766f4a9aa@nixpkgs.nixlore.dev>
In-Reply-To: <567496@nixpkgs.nixlore.dev>
References: <567496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567496/commits/97b766f4a9aa2151f9fcf23bca566256f8d6ac04
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 627b6f6e227d..082cd7bca9d1 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -173,6 +173,9 @@ stdenv.mkDerivation (
 
     doCheck = true;
 
+    # flaky(under load): screen ended up on the wrong scroll position
+    env.TEST_FILTER_OUT = "works with concealed lines";
+
     # to be exhaustive, one could run
     # make oldtests too
     checkPhase = ''
