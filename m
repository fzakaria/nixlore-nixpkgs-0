From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazaar: fix running executable directly
Date: Wed, 18 Mar 2026 14:17:48 +0000
Message-ID: <501033.patch.6c138fc954f3@nixpkgs.nixlore.dev>
In-Reply-To: <501033@nixpkgs.nixlore.dev>
References: <501033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501033/commits/6c138fc954f34aa4d352835e106bec1bd02da8be
X-GitHub-Login: Aleksanaa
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
