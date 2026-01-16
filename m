From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.causal-conv1d: fix inverted broken condition
Date: Fri, 16 Jan 2026 16:09:00 +0000
Message-ID: <480740.patch.330086053a92@nixpkgs.nixlore.dev>
In-Reply-To: <480740@nixpkgs.nixlore.dev>
References: <480740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480740/commits/330086053a92e57cb05cfaa56bb0c07b6f9363a3
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/causal-conv1d/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/causal-conv1d/default.nix b/pkgs/development/python-modules/causal-conv1d/default.nix
index 8902d04fc0e9..e2dd6730c877 100644
--- a/pkgs/development/python-modules/causal-conv1d/default.nix
+++ b/pkgs/development/python-modules/causal-conv1d/default.nix
@@ -87,6 +87,6 @@ buildPythonPackage rec {
 
     # The package requires either CUDA or ROCm.
     # It doesn't work without either, nor with both.
-    broken = cudaSupport != rocmSupport;
+    broken = cudaSupport == rocmSupport;
   };
 }
