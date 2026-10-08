From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grist-core: don't set phases explicitly in enterprise fetcher
Date: Thu, 08 Oct 2026 22:23:51 +0000
Message-ID: <571901.patch.970ad465fdb1@nixpkgs.nixlore.dev>
In-Reply-To: <571901@nixpkgs.nixlore.dev>
References: <571901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571901/commits/970ad465fdb10af0fd3d150e0408ab7cffb82658
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use dontUnpack/dontFixup instead of overriding `phases`.

See https://github.com/NixOS/nixpkgs/issues/28910

Assisted-by: claude-opus-5-5
---
 pkgs/by-name/gr/grist-core/fetch-grist-enterprise.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grist-core/fetch-grist-enterprise.nix b/pkgs/by-name/gr/grist-core/fetch-grist-enterprise.nix
index a6c481d8bdad..d851fe936d07 100644
--- a/pkgs/by-name/gr/grist-core/fetch-grist-enterprise.nix
+++ b/pkgs/by-name/gr/grist-core/fetch-grist-enterprise.nix
@@ -19,10 +19,8 @@ rec {
 
     src = gristSrc;
 
-    phases = [
-      "buildPhase"
-      "installPhase"
-    ];
+    dontUnpack = true;
+    dontFixup = true;
 
     nativeBuildInputs = [
       curl
