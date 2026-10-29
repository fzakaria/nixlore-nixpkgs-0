From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm: use system aws-lc
Date: Thu, 29 Oct 2026 22:32:31 +0000
Message-ID: <580709.patch.5873f6a48039@nixpkgs.nixlore.dev>
In-Reply-To: <580709@nixpkgs.nixlore.dev>
References: <580709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580709/commits/5873f6a48039b81c51635f0a148bf9685b98fcc4
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kanidm uses rustls with the aws-lc crypto backend for tls. we now force
a set of widely used system libraries to use our nixpkgs versions
instead of being vendored by their respective -sys crates, so make it
available for kanidm.
---
 pkgs/servers/kanidm/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/kanidm/generic.nix b/pkgs/servers/kanidm/generic.nix
index 6709f3d0a60a..101558ac7b8f 100644
--- a/pkgs/servers/kanidm/generic.nix
+++ b/pkgs/servers/kanidm/generic.nix
@@ -18,6 +18,7 @@
   nix-update-script,
   pkg-config,
   udev,
+  aws-lc,
   sqlite,
   pam,
   bashInteractive,
@@ -96,6 +97,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     sqlite
     pam
     rust-jemalloc-sys
