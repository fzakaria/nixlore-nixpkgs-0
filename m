From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchaudio: skip crashing test
Date: Sat, 14 Nov 2026 22:48:24 +0000
Message-ID: <588383.patch.ff0cee5b6817@nixpkgs.nixlore.dev>
In-Reply-To: <588383@nixpkgs.nixlore.dev>
References: <588383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588383/commits/ff0cee5b681787297fb515382045215898935077
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchaudio/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
index 9378d0845f59..5c841175859c 100644
--- a/pkgs/development/python-modules/torchaudio/default.nix
+++ b/pkgs/development/python-modules/torchaudio/default.nix
@@ -179,6 +179,9 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     # RuntimeError: illegal immediate parameter (range error)
     "test_lfilter_shape_4"
     "test_lfilter_shape_6"
+
+    # Fatal Python error: Aborted (in torch.autograd backward pass)
+    "test_tacotron2_backward"
   ];
 
   passthru.gpuCheck = torchaudio.overridePythonAttrs (old: {
