From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wandb: fixed forced system dependencies
Date: Thu, 29 Oct 2026 20:34:25 +0000
Message-ID: <580669.patch.92e79759e46c@nixpkgs.nixlore.dev>
In-Reply-To: <580669@nixpkgs.nixlore.dev>
References: <580669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580669/commits/92e79759e46c9d1e02fc324566c7c81c16d26e43
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wandb/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index c19607a3e26a..aa4ceddb3bd6 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -14,6 +14,8 @@
   rustPlatform,
 
   ## parquet-rust-wrapper
+  pkg-config,
+  pkgsHostTarget,
   cacert,
 
   ## wandb
@@ -132,6 +134,12 @@ let
       # build a client at all without system CA certificates.
       # Its setup hook exports `SSL_CERT_FILE`.
       cacert
+      pkg-config
+    ];
+
+    buildInputs = [
+      pkgsHostTarget.aws-lc
+      pkgsHostTarget.zstd
     ];
 
     # The original build script renames the library:
