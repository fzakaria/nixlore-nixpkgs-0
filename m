From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] cosh: unhardcode OpenSSH paths
Date: Thu, 15 Oct 2026 06:16:02 +0000
Message-ID: <574272.patch.69c692cb6c24@nixpkgs.nixlore.dev>
In-Reply-To: <574272@nixpkgs.nixlore.dev>
References: <574272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574272/commits/69c692cb6c24f99611edc4468042161dfbcdbf0a
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosh/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
index 43058ac4d7cb..ea22c2a800dd 100644
--- a/pkgs/by-name/co/cosh/package.nix
+++ b/pkgs/by-name/co/cosh/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   rustPlatform,
   pkg-config,
+  openssh,
   openssl,
   sqlite,
 }:
@@ -37,6 +38,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "doc"
   ];
 
+  # Remove hardcoded paths
+  postPatch = ''
+    substituteInPlace lib/ssh-agent.ch \
+      --replace-fail "/usr/bin/ssh-add" "${lib.getBin openssh}/bin/ssh-add" \
+      --replace-fail "/usr/bin/ssh-agent" "${lib.getBin openssh}/bin/ssh-agent"
+  '';
+
   # Makefile expects the binary at target/release/cosh, but the already-ran
   # cargoBuildHook builds with --target, so the binary ends up @
   # target/<triple>/release/cosh; symlinking to avoid a second full `cargo
