From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vllm: add optional-dependencies.audio
Date: Wed, 26 Nov 2025 22:09:27 +0000
Message-ID: <465397.patch.46fb62a89aaa@nixpkgs.nixlore.dev>
In-Reply-To: <465397@nixpkgs.nixlore.dev>
References: <465397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465397/commits/46fb62a89aaa99d073f81f9d65310d5dbf0776d4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vllm/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index fb030ed2665b..5097a3202cbf 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -75,6 +75,11 @@
   setproctitle,
   openai-harmony,
 
+  # optional-dependencies
+  # audio
+  librosa,
+  soundfile,
+
   # internal dependency - for overriding in overlays
   vllm-flash-attn ? null,
 
@@ -463,6 +468,15 @@ buildPythonPackage rec {
     flashinfer
   ];
 
+  optional-dependencies = {
+    audio = [
+      librosa
+      soundfile
+      mistral-common
+    ]
+    ++ mistral-common.optional-dependencies.audio;
+  };
+
   dontUseCmakeConfigure = true;
   cmakeFlags = [
   ]
