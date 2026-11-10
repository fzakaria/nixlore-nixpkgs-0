From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdtoolkit_3: fix build
Date: Tue, 10 Nov 2026 14:20:21 +0000
Message-ID: <586134.patch.3f3438c57421@nixpkgs.nixlore.dev>
In-Reply-To: <586134@nixpkgs.nixlore.dev>
References: <586134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586134/commits/3f3438c574218673ff25f7ffe628621177dfcbff
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdtoolkit_3/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gd/gdtoolkit_3/package.nix b/pkgs/by-name/gd/gdtoolkit_3/package.nix
index b1220017c691..902d75083fca 100644
--- a/pkgs/by-name/gd/gdtoolkit_3/package.nix
+++ b/pkgs/by-name/gd/gdtoolkit_3/package.nix
@@ -11,6 +11,7 @@ let
     self = python;
     packageOverrides = self: super: {
       lark = super.lark.overridePythonAttrs (old: rec {
+        pname = "lark-parser";
         # gdtoolkit needs exactly this lark version
         version = "0.8.0";
         src = fetchFromGitHub {
