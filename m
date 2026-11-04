From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chromium: enable structuredAttrs for gnrt
Date: Wed, 04 Nov 2026 08:49:50 +0000
Message-ID: <583105.patch.a3aff5aaa3eb@nixpkgs.nixlore.dev>
In-Reply-To: <583105@nixpkgs.nixlore.dev>
References: <583105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583105/commits/a3aff5aaa3ebbb599118d660bfee49dd78a13e22
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 23dab07f4315..d9303cec2038 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -275,6 +275,8 @@ let
     pname = "gnrt";
     version = "0-unstable";
 
+    __structuredAttrs = true;
+
     # TODO: Rework how chromium and electron pass src to gnrt or offload gnrt entirely
     src = upstream-info.gclientDeps."src".path or chromiumDeps."src";
     sourceRoot =
