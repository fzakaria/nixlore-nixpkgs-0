From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrapFirefox: avoid resetting permissions during executable copies
Date: Sun, 06 Dec 2026 08:01:10 +0000
Message-ID: <598240.patch.a70895aade70@nixpkgs.nixlore.dev>
In-Reply-To: <598240@nixpkgs.nixlore.dev>
References: <598240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598240/commits/a70895aade708d4af9d9f58c2010f751b773311e
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (gpt-6.2-sol)
---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index a8c04f9f89e1..d6f6406ace42 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -417,7 +417,7 @@ let
           find . -type f \( -not -name "${applicationName}" \) -exec ln -sT "${browser}"/{} "$out"/{} \;
 
           find . -type f \( -name "${applicationName}" -o -name "${applicationName}-bin" \) -print0 | while read -d $'\0' f; do
-            cp -P --no-preserve=mode,ownership --remove-destination "${browser}/$f" "$out/$f"
+            cp -P --remove-destination "${browser}/$f" "$out/$f"
             chmod a+rwx "$out/$f"
           done
 
