From: "remix7531" <131352678+remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocqPackages.VST: propagate the CompCert proof output
Date: Mon, 30 Nov 2026 16:08:31 +0000
Message-ID: <595641.patch.8a70e566a78b@nixpkgs.nixlore.dev>
In-Reply-To: <595641@nixpkgs.nixlore.dev>
References: <595641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595641/commits/8a70e566a78bff4b3902b7e267733016f38955f9
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rocq-core.withPackages builds the Rocq load path from the propagated
outputs. Include compcert.lib so VST users can load compiled CompCert
modules such as compcert.common.AST.
---
 pkgs/development/rocq-modules/VST/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/VST/default.nix b/pkgs/development/rocq-modules/VST/default.nix
index 89b8577ed08b..47df1dc0c876 100644
--- a/pkgs/development/rocq-modules/VST/default.nix
+++ b/pkgs/development/rocq-modules/VST/default.nix
@@ -59,7 +59,10 @@ in
   release."2.8".hash = "sha256-cyK88uzorRfjapNQ6XgQEmlbWnDsiyLve5po1VG52q0=";
   releaseRev = v: "v${v}";
   buildInputs = [ ITree ];
-  propagatedBuildInputs = [ compcert ];
+  propagatedBuildInputs = [
+    compcert
+    compcert.lib
+  ];
 
   preConfigure = ''
     patchShebangs util
