From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitrokey-app2: mark broken
Date: Wed, 18 Nov 2026 09:38:34 +0000
Message-ID: <589850.patch.4f8569d7b2ea@nixpkgs.nixlore.dev>
In-Reply-To: <589850@nixpkgs.nixlore.dev>
References: <589850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589850/commits/4f8569d7b2eafb984ca36d6d810f295b3080c062
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nitrokey-app2 2.5.2 up to the latest available release 2.7.1 is
incompatible with current releases of dependencies by the same vendor.

We have to mark nitrokey-app2 as broken until upstream makes a new
release for it.

https://github.com/NixOS/nixpkgs/pull/539029#issuecomment-5918451143
https://github.com/Nitrokey/nitrokey-app2/issues/504
---
 pkgs/by-name/ni/nitrokey-app2/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ni/nitrokey-app2/package.nix b/pkgs/by-name/ni/nitrokey-app2/package.nix
index fc9b2c6b2f83..78b7d40c5f61 100644
--- a/pkgs/by-name/ni/nitrokey-app2/package.nix
+++ b/pkgs/by-name/ni/nitrokey-app2/package.nix
@@ -77,5 +77,14 @@ python3Packages.buildPythonApplication rec {
       panicgh
     ];
     mainProgram = "nitrokeyapp";
+    # nitrokey-app2 2.5.2 up to the latest available release 2.7.1 is
+    # incompatible with current releases of dependencies by the same vendor.
+    #
+    # We have to mark nitrokey-app2 as broken until upstream makes a new
+    # release for it.
+    #
+    # https://github.com/NixOS/nixpkgs/pull/539029#issuecomment-5918451143
+    # https://github.com/Nitrokey/nitrokey-app2/issues/504
+    broken = true;
   };
 }
