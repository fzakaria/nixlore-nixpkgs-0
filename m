From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] renode{,-unstable}: remove WindowsDesktop dependency
Date: Tue, 27 Oct 2026 13:47:03 +0000
Message-ID: <579658.patch.673e0983c86a@nixpkgs.nixlore.dev>
In-Reply-To: <579658@nixpkgs.nixlore.dev>
References: <579658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579658/commits/673e0983c86a21c7658fbf2323ae3597dcc28f18
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renode-unstable/deps.json | 5 -----
 pkgs/by-name/re/renode/deps.json          | 5 -----
 pkgs/by-name/re/renode/package.nix        | 2 ++
 3 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/re/renode-unstable/deps.json b/pkgs/by-name/re/renode-unstable/deps.json
index 2a4242b5dc03..69cc1f46da0e 100644
--- a/pkgs/by-name/re/renode-unstable/deps.json
+++ b/pkgs/by-name/re/renode-unstable/deps.json
@@ -164,11 +164,6 @@
     "version": "5.0.0",
     "hash": "sha256-mGUKg+bmB5sE/DCwsTwCsbe00MCwpgxsVW3nCtQiSmo="
   },
-  {
-    "pname": "Microsoft.WindowsDesktop.App.Ref",
-    "version": "10.0.12",
-    "hash": "sha256-omruH9MPqONFT43CGi3/ZDuw8UkqIp0kZhTfq/CMr4k="
-  },
   {
     "pname": "Mono.Cecil",
     "version": "0.11.3",
diff --git a/pkgs/by-name/re/renode/deps.json b/pkgs/by-name/re/renode/deps.json
index 2a4242b5dc03..69cc1f46da0e 100644
--- a/pkgs/by-name/re/renode/deps.json
+++ b/pkgs/by-name/re/renode/deps.json
@@ -164,11 +164,6 @@
     "version": "5.0.0",
     "hash": "sha256-mGUKg+bmB5sE/DCwsTwCsbe00MCwpgxsVW3nCtQiSmo="
   },
-  {
-    "pname": "Microsoft.WindowsDesktop.App.Ref",
-    "version": "10.0.12",
-    "hash": "sha256-omruH9MPqONFT43CGi3/ZDuw8UkqIp0kZhTfq/CMr4k="
-  },
   {
     "pname": "Mono.Cecil",
     "version": "0.11.3",
diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
index e44e28a260f6..912ca0194968 100644
--- a/pkgs/by-name/re/renode/package.nix
+++ b/pkgs/by-name/re/renode/package.nix
@@ -103,6 +103,8 @@ buildDotnetModule (finalAttrs: {
     "-p:Architecture=${hostArch}"
     "-p:Version=${lib.head (lib.splitString "-" finalAttrs.version)}"
     "-p:InformationalVersion=${finalAttrs.version}+git${finalAttrs.src.rev}"
+    # this removes the Microsoft.WindowsDesktop.App.Ref dependency
+    "-p:EnableWindowsTargeting=false"
   ];
 
   dotnetInstallFlags = [ "-p:TargetFramework=${targetFramework}" ];
