From: "Joseph LaFreniere" <git@lafreniere.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tea: use installShellFiles for PowerShell completion
Date: Sat, 04 Apr 2026 05:05:12 +0000
Message-ID: <506501.patch.52402af42214@nixpkgs.nixlore.dev>
In-Reply-To: <506501@nixpkgs.nixlore.dev>
References: <506501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506501/commits/52402af4221466cffaa68138cd41693d1cf5de5a
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tea/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/tea/package.nix b/pkgs/by-name/te/tea/package.nix
index a8fe85f314ec..23f2273b2c18 100644
--- a/pkgs/by-name/te/tea/package.nix
+++ b/pkgs/by-name/te/tea/package.nix
@@ -43,11 +43,9 @@ buildGoModule (finalAttrs: {
     installShellCompletion --cmd tea \
       --bash <($out/bin/tea completion bash) \
       --fish <($out/bin/tea completion fish) \
+      --powershell <($out/bin/tea completion pwsh) \
       --zsh <($out/bin/tea completion zsh)
 
-    mkdir $out/share/powershell/ -p
-    $out/bin/tea completion pwsh > $out/share/powershell/tea.Completion.ps1
-
     $out/bin/tea man --out $out/share/man/man1/tea.1
   '';
 
