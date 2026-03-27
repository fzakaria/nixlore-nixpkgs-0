From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pwru: fix version unknown
Date: Fri, 27 Mar 2026 19:28:35 +0000
Message-ID: <504211.patch.638076636dd8@nixpkgs.nixlore.dev>
In-Reply-To: <504211@nixpkgs.nixlore.dev>
References: <504211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504211/commits/638076636dd823bbede5396d1b6e11517bd420ad
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pw/pwru/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pw/pwru/package.nix b/pkgs/by-name/pw/pwru/package.nix
index d246f0ebcf18..caf7b78138c1 100644
--- a/pkgs/by-name/pw/pwru/package.nix
+++ b/pkgs/by-name/pw/pwru/package.nix
@@ -25,6 +25,10 @@ buildGoModule (finalAttrs: {
 
   buildInputs = [ libpcap ];
 
+  ldflags = [
+    "-X github.com/cilium/pwru/internal/pwru.Version=v${finalAttrs.version}"
+  ];
+
   postPatch = ''
     substituteInPlace internal/libpcap/compile.go \
       --replace "-static" ""
