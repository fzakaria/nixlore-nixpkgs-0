From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] orc: enable structuredAttrs
Date: Fri, 04 Dec 2026 14:31:58 +0000
Message-ID: <597517.patch.75b3295ce1ec@nixpkgs.nixlore.dev>
In-Reply-To: <597517@nixpkgs.nixlore.dev>
References: <597517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597517/commits/75b3295ce1ecb4860376fcd475e57cff21bab6bd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/or/orc/package.nix b/pkgs/by-name/or/orc/package.nix
index 51dd2b6b05c7..8470c0b331fb 100644
--- a/pkgs/by-name/or/orc/package.nix
+++ b/pkgs/by-name/or/orc/package.nix
@@ -70,6 +70,8 @@ stdenv.mkDerivation (finalAttrs: {
       && lib.versionAtLeast stdenv.cc.version "12"
     );
 
+  __structuredAttrs = true;
+
   passthru = {
     tests = {
       inherit (gst_all_1) gst-plugins-good gst-plugins-bad gst-plugins-ugly;
