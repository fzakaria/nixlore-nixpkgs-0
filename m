From: "kiara" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/by-name/cr/crush/package.nix
Date: Thu, 31 Jul 2025 19:33:32 +0000
Message-ID: <429934.patch.abbaab7846e8@nixpkgs.nixlore.dev>
In-Reply-To: <429934@nixpkgs.nixlore.dev>
References: <429934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429934/commits/abbaab7846e8aea5296cc7668adacf00a544ec8c
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>
---
 pkgs/by-name/cr/crush/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/cr/crush/package.nix b/pkgs/by-name/cr/crush/package.nix
index fd87a11df664..66190a460dd8 100644
--- a/pkgs/by-name/cr/crush/package.nix
+++ b/pkgs/by-name/cr/crush/package.nix
@@ -26,6 +26,11 @@ buildGoModule rec {
   # doCheck = false;
   checkFlags = [ "-skip=TestMain" ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "The glamourous AI coding agent for your favourite terminal";
     homepage = "https://github.com/charmbracelet/crush";
