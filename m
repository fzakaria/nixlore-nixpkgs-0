From: "otakutyrant" <otakutyrant@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wayshot: install Nushell completion and add maintainer
Date: Thu, 10 Dec 2026 07:30:01 +0000
Message-ID: <600200.patch.45e5e9453f6a@nixpkgs.nixlore.dev>
In-Reply-To: <600200@nixpkgs.nixlore.dev>
References: <600200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600200/commits/45e5e9453f6a9a26f848ff5137a0d6d0607204b7
X-GitHub-Login: otakutyrant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210073001.QLDBZ75Kmjf5jeexlx3B_NBQK7phm6w1OqVFMD7_jeg@z>

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/wa/wayshot/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wayshot/package.nix b/pkgs/by-name/wa/wayshot/package.nix
index 3786c1a304d3..37c7a4833321 100644
--- a/pkgs/by-name/wa/wayshot/package.nix
+++ b/pkgs/by-name/wa/wayshot/package.nix
@@ -63,7 +63,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --cmd wayshot \
       --bash <($out/bin/wayshot --completions bash) \
       --fish <($out/bin/wayshot --completions fish) \
-      --zsh <($out/bin/wayshot --completions zsh)
+      --zsh <($out/bin/wayshot --completions zsh) \
+      --nushell <($out/bin/wayshot --completions nushell)
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -75,6 +76,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       id3v1669
       Subserial
+      otakutyrant
     ];
     platforms = lib.platforms.linux;
     mainProgram = "wayshot";
