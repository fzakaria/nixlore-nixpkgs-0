From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cc-wrapper: enable strictDeps and structuredAttrs for win-dll-hook.sh
Date: Tue, 11 Aug 2026 12:14:21 +0000
Message-ID: <551467.patch.df14ed8b0221@nixpkgs.nixlore.dev>
In-Reply-To: <551467@nixpkgs.nixlore.dev>
References: <551467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551467/commits/df14ed8b022132f6fe867d19b9b00c7f5d1db0c8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 6644eaba3e75..7ccf7b01888e 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -634,6 +634,8 @@ stdenvNoCC.mkDerivation {
     stdenvNoCC.mkDerivation {
       name = "win-dll-hook.sh";
       dontUnpack = true;
+      strictDeps = true;
+      __structuredAttrs = true;
       installPhase =
         if targetPlatform.isCygwin then
           ''
