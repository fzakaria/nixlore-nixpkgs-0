From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpclient: keep nixpkgs-update opt-out visible
Date: Thu, 02 Jul 2026 23:32:08 +0000
Message-ID: <537978.patch.60f62af6ed62@nixpkgs.nixlore.dev>
In-Reply-To: <537978@nixpkgs.nixlore.dev>
References: <537978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537978/commits/60f62af6ed62bce8f5f455ee79f1f415e6349e0d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 344a3c2437 we attempted to disable bot updates on gpclient. But it
didn't work because of a quirk in bot logic.

Re-inherit the description locally so meta.position points at gpclient
while preserving the inherited metadata text.

Precedent: https://github.com/NixOS/nixpkgs/commit/fab23265d6c6678e49a0526d6111ac8a9c26fdc9

Assisted-by: gpt-5.5 xhigh
---
 pkgs/by-name/gp/gpclient/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
index d950e936f37c..cd98abf9d7a5 100644
--- a/pkgs/by-name/gp/gpclient/package.nix
+++ b/pkgs/by-name/gp/gpclient/package.nix
@@ -41,11 +41,15 @@ rustPlatform.buildRustPackage {
   # nixpkgs-update: no auto update
   inherit (gpauth)
     cargoHash
-    meta
     src
     version
     ;
 
+  meta = gpauth.meta // {
+    # Re-anchor meta.position here so nixpkgs-update sees the opt-out above.
+    inherit (gpauth.meta) description;
+  };
+
   buildAndTestSubdir = "apps/gpclient";
 
   nativeBuildInputs = [
