From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/27] manix: install nushell completions
Date: Mon, 19 Oct 2026 09:58:38 +0000
Message-ID: <575942.patch.56700324f63f@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/56700324f63f9ef323d180d62246e69cff84b9ec
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ma/manix/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/manix/package.nix b/pkgs/by-name/ma/manix/package.nix
index 4b4e41483460..57710571c1e6 100644
--- a/pkgs/by-name/ma/manix/package.nix
+++ b/pkgs/by-name/ma/manix/package.nix
@@ -26,6 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --cmd manix \
       --bash <($out/bin/manix --generate bash "") \
       --fish <($out/bin/manix --generate fish "") \
+      --nushell <($out/bin/manix --generate nu "") \
       --zsh <($out/bin/manix --generate zsh "")
     $out/bin/manix --print-man "" > manix.1
     installManPage manix.1
