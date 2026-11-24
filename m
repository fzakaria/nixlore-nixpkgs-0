From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mslk: drop the flydsl requirement on ROCm
Date: Tue, 24 Nov 2026 14:51:08 +0000
Message-ID: <592609.patch.a96937fd7a7a@nixpkgs.nixlore.dev>
In-Reply-To: <592609@nixpkgs.nixlore.dev>
References: <592609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592609/commits/a96937fd7a7af1a5842a46ae81705b9356226181
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mslk's setup.py adds flydsl==<pinned> to install_requires whenever torch
is a ROCm build. flydsl is not packaged, so pythonRuntimeDepsCheck fails
mslk, and xformers with it, under config.rocmSupport. mslk only imports
flydsl lazily behind is_flydsl_available(), so the requirement can go.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/mslk/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/mslk/default.nix b/pkgs/development/python-modules/mslk/default.nix
index d5427badc34d..4acd0f75aff4 100644
--- a/pkgs/development/python-modules/mslk/default.nix
+++ b/pkgs/development/python-modules/mslk/default.nix
@@ -56,6 +56,11 @@ buildPythonPackage (finalAttrs: {
     torch
   ];
 
+  # setup.py makes flydsl a hard requirement whenever torch is a ROCm build,
+  # but mslk only imports it lazily behind is_flydsl_available(). flydsl is
+  # not packaged, so drop it to keep mslk (and xformers) building with ROCm.
+  pythonRemoveDeps = [ "flydsl" ];
+
   pythonImportsCheck = [
     "mslk"
     "mslk.attention.fmha"
