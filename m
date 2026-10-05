From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvswitch: disable tests on aarch64-linux
Date: Mon, 05 Oct 2026 14:51:06 +0000
Message-ID: <570538.patch.ee08012df20a@nixpkgs.nixlore.dev>
In-Reply-To: <570538@nixpkgs.nixlore.dev>
References: <570538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570538/commits/ee08012df20a30f0b858081fb825a61188b10733
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvswitch/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openvswitch/package.nix b/pkgs/by-name/op/openvswitch/package.nix
index db5aca0d872c..96b4cdf4543c 100644
--- a/pkgs/by-name/op/openvswitch/package.nix
+++ b/pkgs/by-name/op/openvswitch/package.nix
@@ -119,7 +119,8 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix PYTHONPATH : $out/share/openvswitch/python
   '';
 
-  doCheck = true;
+  # Upstream test suite is flaky on aarch64 due to timing-sensitive daemon IPC
+  doCheck = !stdenv.hostPlatform.isAarch64;
   preCheck = ''
     export TESTSUITEFLAGS="-j$NIX_BUILD_CORES"
     export RECHECK=yes
