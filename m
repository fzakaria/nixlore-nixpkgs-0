From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] bazaar: fix running executable directly
Date: Thu, 16 Apr 2026 08:20:01 +0000
Message-ID: <510525.patch.9360611e35fe@nixpkgs.nixlore.dev>
In-Reply-To: <510525@nixpkgs.nixlore.dev>
References: <510525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510525/commits/9360611e35fef3c764bef9093b3beddc8b825f12
X-GitHub-Login: aiwao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazaar/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ba/bazaar/package.nix b/pkgs/by-name/ba/bazaar/package.nix
index 521a9b8f94cd..573a087aa29f 100644
--- a/pkgs/by-name/ba/bazaar/package.nix
+++ b/pkgs/by-name/ba/bazaar/package.nix
@@ -66,6 +66,13 @@ stdenv.mkDerivation (finalAttrs: {
     libsecret
   ];
 
+  # bazaar needs bazaar-dl-worker in path
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : $out/bin
+    )
+  '';
+
   passthru = {
     updateScript = nix-update-script { };
   };
