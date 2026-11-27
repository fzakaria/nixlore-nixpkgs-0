From: "elysia" <3302843873@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spacewalk: enable strictDeps and structuredAttrs
Date: Fri, 27 Nov 2026 14:59:03 +0000
Message-ID: <594213.patch.8fbf3aa1c7a8@nixpkgs.nixlore.dev>
In-Reply-To: <594213@nixpkgs.nixlore.dev>
References: <594213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594213/commits/8fbf3aa1c7a88c147e0f8eefd9685b0d113fdc63
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/sp/spacewalk/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sp/spacewalk/package.nix b/pkgs/by-name/sp/spacewalk/package.nix
index beb295ff284c..6ab06bae36a5 100644
--- a/pkgs/by-name/sp/spacewalk/package.nix
+++ b/pkgs/by-name/sp/spacewalk/package.nix
@@ -4,10 +4,14 @@
   stdenvNoCC,
   unzip,
 }:
+
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "spacewalk";
   version = "0.1.2";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     url = "https://github.com/InsaneArts/Spacewalk/releases/download/v${finalAttrs.version}/Spacewalk-v${finalAttrs.version}.zip";
     hash = "sha256-U6LJJ1dv4OR6HDJCjENxcXRwacKxDh3+JUC2h401vuI=";
