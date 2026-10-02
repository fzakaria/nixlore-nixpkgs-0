From: "Abdurrahman Hussain" <abdurrahman@nexthop.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dts-lsp: fix cargoHash
Date: Fri, 02 Oct 2026 23:15:17 +0000
Message-ID: <569613.patch.8ab19fea0325@nixpkgs.nixlore.dev>
In-Reply-To: <569613@nixpkgs.nixlore.dev>
References: <569613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569613/commits/8ab19fea0325fe8f56117c5c0a2893f2f1c80039
X-GitHub-Login: abdurrahman-nexthop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 0.1.5 -> 0.1.7 bump (47c86ae5) left the cargoHash from 0.1.5, so the
build fails in the cargo-setup hook with "Cargo.lock is not the same in
/build/dts-lsp-0.1.7-vendor": 0.1.6 and 0.1.7 pulled in new dependencies
(zmij, syn 3.0.6) that the vendored lock does not contain.

Co-Authored-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/dt/dts-lsp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dt/dts-lsp/package.nix b/pkgs/by-name/dt/dts-lsp/package.nix
index 93d2639e5247..6661ae7ea36e 100644
--- a/pkgs/by-name/dt/dts-lsp/package.nix
+++ b/pkgs/by-name/dt/dts-lsp/package.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-d2yiJ8vP3DuwnHGe4dq3B72XouW07We3zy4SSrKUoBo=";
   };
 
-  cargoHash = "sha256-533Eubyltz4aDpUNRB4s2wZQ1kAr7SrnMWntxnoNjHk=";
+  cargoHash = "sha256-Sfr8BIrEQ6koYbjn5dW+pEdkVc6db/8aNJebUIcg3N4=";
 
   passthru.updateScript = nix-update-script { };
 
