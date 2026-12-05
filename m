From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rtmpdump: enable strictDeps
Date: Sat, 05 Dec 2026 13:50:57 +0000
Message-ID: <597936.patch.d8c173eea3d1@nixpkgs.nixlore.dev>
In-Reply-To: <597936@nixpkgs.nixlore.dev>
References: <597936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597936/commits/d8c173eea3d1230df3ef653267190dccfcc480be
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtmpdump/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rt/rtmpdump/package.nix b/pkgs/by-name/rt/rtmpdump/package.nix
index 12590109a1fd..a5610d990b43 100644
--- a/pkgs/by-name/rt/rtmpdump/package.nix
+++ b/pkgs/by-name/rt/rtmpdump/package.nix
@@ -58,6 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional opensslSupport openssl;
 
+  strictDeps = true;
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--help";
   doInstallCheck = true;
