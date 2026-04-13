From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mas: add unsupported system throw
Date: Mon, 13 Apr 2026 20:20:41 +0000
Message-ID: <509715.patch.d4806933458e@nixpkgs.nixlore.dev>
In-Reply-To: <509715@nixpkgs.nixlore.dev>
References: <509715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509715/commits/d4806933458e8c9754a925fbc9515ff4212f113f
X-GitHub-Login: tiferrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 33059472aeb23cfede5b792a8c2f649929dc8aed)
---
 pkgs/by-name/ma/mas/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
index 8b9fa563a5b1..2bae1f81dbf8 100644
--- a/pkgs/by-name/ma/mas/package.nix
+++ b/pkgs/by-name/ma/mas/package.nix
@@ -26,7 +26,8 @@ stdenvNoCC.mkDerivation rec {
             hash = "sha256-8zaZOPOCyLHOFmHhviJXIy5SB5trqQM/MFHhB9ygilQ=";
           };
         }
-        .${stdenvNoCC.hostPlatform.system};
+        .${stdenvNoCC.hostPlatform.system}
+          or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
     in
     fetchurl {
       url = "https://github.com/mas-cli/mas/releases/download/v${version}/mas-${version}-${sources.arch}.pkg";
