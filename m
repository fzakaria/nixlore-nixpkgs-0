From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fetchsvn: enable strictDeps, enable structuredAttrs
Date: Fri, 14 Aug 2026 20:26:10 +0000
Message-ID: <552753.patch.b38dac0c5560@nixpkgs.nixlore.dev>
In-Reply-To: <552753@nixpkgs.nixlore.dev>
References: <552753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552753/commits/b38dac0c5560fcbb63d4b75cfe4f9ad8ff2c52ca
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchsvn/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchsvn/default.nix b/pkgs/build-support/fetchsvn/default.nix
index 6f07626f69c1..64d1514c3c97 100644
--- a/pkgs/build-support/fetchsvn/default.nix
+++ b/pkgs/build-support/fetchsvn/default.nix
@@ -66,7 +66,12 @@ else
     ]
     ++ lib.optional sshSupport openssh;
 
-    SVN_SSH = if sshSupport then "${buildPackages.openssh}/bin/ssh" else null;
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    env = lib.optionalAttrs sshSupport {
+      SVN_SSH = lib.getExe buildPackages.openssh;
+    };
 
     outputHashAlgo = if hash != "" then null else "sha256";
     outputHashMode = "recursive";
