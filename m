From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbsd: skip individual updates for base packages
Date: Fri, 04 Dec 2026 00:19:24 +0000
Message-ID: <597274.patch.996ca000425f@nixpkgs.nixlore.dev>
In-Reply-To: <597274@nixpkgs.nixlore.dev>
References: <597274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597274/commits/996ca000425f87f26a5dbe87af7d69e39ce10eb0
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Astra)
---
 pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
index 761200da5539..c00b2438531c 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
@@ -52,6 +52,8 @@ lib.makeOverridable (
   stdenv'.mkDerivation (
     rec {
       pname = "${attrs.pname or (baseNameOf attrs.path)}-openbsd";
+      # Updated with OpenBSD
+      # nixpkgs-update: no auto update
       version = "0";
       src = runCommand "${pname}-filtered-src" { nativeBuildInputs = [ rsync ]; } ''
         for p in ${lib.concatStringsSep " " ([ attrs.path ] ++ attrs.extraPaths or [ ])}; do
