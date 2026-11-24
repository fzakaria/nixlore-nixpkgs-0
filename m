From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] pythonPackages/neuron-full: remove
Date: Tue, 24 Nov 2026 19:50:31 +0000
Message-ID: <592689.patch.345692c1a90a@nixpkgs.nixlore.dev>
In-Reply-To: <592689@nixpkgs.nixlore.dev>
References: <592689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592689/commits/345692c1a90a7eb73a48cfaedbf700eed4249469
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails evaluation on instantiation. It's only used inside
`neuronpy`, so inline it there.
---
 pkgs/top-level/python-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9636520fb335..c2713698ba61 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12194,9 +12194,7 @@ self: super: with self; {
 
   neurokit2 = callPackage ../development/python-modules/neurokit2 { };
 
-  neuron-full = pkgs.neuron-full.override { python3 = python; };
-
-  neuronpy = toPythonModule neuron-full;
+  neuronpy = toPythonModule (pkgs.neuron-full.override { python3 = python; });
 
   nevow = callPackage ../development/python-modules/nevow { };
 
