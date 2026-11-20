From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] w3m.mktable: enable strictDeps, enable structuredAttrs
Date: Fri, 20 Nov 2026 18:43:43 +0000
Message-ID: <590957.patch.9f8e84400038@nixpkgs.nixlore.dev>
In-Reply-To: <590957@nixpkgs.nixlore.dev>
References: <590957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590957/commits/9f8e84400038d4f77e672a37d733d7a5c150abd9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/w3/w3m/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/w3/w3m/package.nix b/pkgs/by-name/w3/w3m/package.nix
index 9014f39f8256..bc2a8e4f1e1f 100644
--- a/pkgs/by-name/w3/w3m/package.nix
+++ b/pkgs/by-name/w3/w3m/package.nix
@@ -29,8 +29,12 @@ let
     inherit (w3m) src;
     nativeBuildInputs = [
       pkg-config
-      boehmgc
     ];
+    buildInputs = [
+      buildPackages.boehmgc
+    ];
+    strictDeps = true;
+    __structuredAttrs = true;
     makeFlags = [ "mktable" ];
     installPhase = ''
       install -D mktable $out/bin/mktable
