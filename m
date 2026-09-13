From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/39] cwtch-ui: make extraWrapProgramArgs a list
Date: Sun, 13 Sep 2026 16:10:35 +0000
Message-ID: <562933.patch.3e557e13f5d2@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/3e557e13f5d23c96062f02a8031500b6c5a1e710
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cw/cwtch-ui/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cw/cwtch-ui/package.nix b/pkgs/by-name/cw/cwtch-ui/package.nix
index 69e55e1e193d..1cad11da8cf1 100644
--- a/pkgs/by-name/cw/cwtch-ui/package.nix
+++ b/pkgs/by-name/cw/cwtch-ui/package.nix
@@ -38,7 +38,12 @@ flutter344.buildFlutterApplication {
   # These things are added to LD_LIBRARY_PATH, but not PATH
   runtimeDependencies = [ cwtch ];
 
-  extraWrapProgramArgs = "--prefix PATH : ${lib.makeBinPath [ tor ]}";
+  extraWrapProgramArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ tor ])
+  ];
 
   postInstall = ''
     mkdir -p $out/share/applications
