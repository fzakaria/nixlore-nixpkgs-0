From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] slack: fix eval on unsupported systems
Date: Thu, 16 Jul 2026 16:38:35 +0000
Message-ID: <542642.patch.a51d12f0fc27@nixpkgs.nixlore.dev>
In-Reply-To: <542642@nixpkgs.nixlore.dev>
References: <542642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542642/commits/a51d12f0fc27aee5be0687bb1c317705b5fc9372
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sl/slack/package.nix b/pkgs/by-name/sl/slack/package.nix
index d347bd66ef14..897537c4fe83 100644
--- a/pkgs/by-name/sl/slack/package.nix
+++ b/pkgs/by-name/sl/slack/package.nix
@@ -34,5 +34,5 @@ let
 in
 callPackage (if stdenvNoCC.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) {
   inherit pname passthru meta;
-  inherit (sources.${system} or (throw "Unsupported system: ${system}")) version src;
+  inherit (sources.${system} or sources.x86_64-linux) version src;
 }
