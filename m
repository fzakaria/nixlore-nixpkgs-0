From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vault: disable tests
Date: Mon, 26 Oct 2026 13:56:59 +0000
Message-ID: <579229.patch.2799f22a5443@nixpkgs.nixlore.dev>
In-Reply-To: <579229@nixpkgs.nixlore.dev>
References: <579229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579229/commits/2799f22a54439bbbe97e3e2f33eba6cef7a4e780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vault> go: downloading github.com/emicklei/go-restful/v3 v3.12.2
vault> go: downloading github.com/andybalholm/brotli v1.2.0
vault> buildPhase completed in 5 minutes 1 seconds
vault> Running phase: checkPhase
vault> ok       github.com/hashicorp/vault      0.070s [no tests to run]
vault> checkPhase completed in 4 minutes 33 seconds
vault> Running phase: installPhase
vault> Running phase: fixupPhase
---
 pkgs/by-name/va/vault/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/va/vault/package.nix b/pkgs/by-name/va/vault/package.nix
index ec92e58ba9d9..b0cf5763a5ae 100644
--- a/pkgs/by-name/va/vault/package.nix
+++ b/pkgs/by-name/va/vault/package.nix
@@ -42,6 +42,9 @@ buildGoModule (finalAttrs: {
     "-X github.com/hashicorp/vault/sdk/version.VersionPrerelease="
   ];
 
+  # no tests are actually run
+  doCheck = false;
+
   postInstall = ''
     echo "complete -C $out/bin/vault vault" > vault.bash
     installShellCompletion vault.bash
