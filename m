From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openssh: fix sshd under jemalloc on aarch64
Date: Thu, 19 Nov 2026 19:28:37 +0000
Message-ID: <590565.patch.ab0daa7c83c6@nixpkgs.nixlore.dev>
In-Reply-To: <590565@nixpkgs.nixlore.dev>
References: <590565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590565/commits/ab0daa7c83c6a0567e0e7d625e7acb3ef7efb3c6
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/common.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index d3d4ee7f0392..0de1a3b0527e 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -80,6 +80,13 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/openssh/openssh-portable/commit/102bee7f3a873b39784c909ba238c90b0b4c395f.patch";
       hash = "sha256-78EBwPsR5NREMGQYvfFLBeW6p4AyrnMs8rEGwdiTt0g=";
     })
+
+    # Allow sshd to work with alternative memory allocators.
+    (fetchpatch {
+      name = "Allow-MAP_NORESERVE-in-sandbox-seccomp-filter-maps.patch";
+      url = "https://marc.info/?l=openssh-unix-dev&m=170267462311675&q=raw";
+      hash = "sha256-f9r4kRik7Vi/a/vSBb6OoQjwjP3TTiwnzdY1PZ0bJzo=";
+    })
   ]
   ++ extraPatches;
 
