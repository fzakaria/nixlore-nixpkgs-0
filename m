From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-alertmanager: fix ui build
Date: Tue, 25 Aug 2026 02:26:32 +0000
Message-ID: <556289.patch.9aedad8eb453@nixpkgs.nixlore.dev>
In-Reply-To: <556289@nixpkgs.nixlore.dev>
References: <556289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556289/commits/9aedad8eb453de126fc7f7a7029af2b5fef352fd
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follow up from https://github.com/NixOS/nixpkgs/commit/bab9648f114253ff920e20ea82ebb822ad559229
---
 pkgs/by-name/pr/prometheus-alertmanager/elm-ui.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/prometheus-alertmanager/elm-ui.nix b/pkgs/by-name/pr/prometheus-alertmanager/elm-ui.nix
index 8beaa9c5f34e..7c0422035e05 100644
--- a/pkgs/by-name/pr/prometheus-alertmanager/elm-ui.nix
+++ b/pkgs/by-name/pr/prometheus-alertmanager/elm-ui.nix
@@ -13,6 +13,7 @@ buildNpmPackage (finalAttrs: {
   postPatch = ''
     # don't download elm from github
     sed -i '/"elm":/d' package.json
+    substituteInPlace elm.json --replace-fail "0.19.1" "${elmPackages.elm.version}"
   '';
 
   postConfigure = (
