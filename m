From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gsasl: enable strictDeps
Date: Thu, 26 Nov 2026 09:48:00 +0000
Message-ID: <593522.patch.7d72c5b22c2f@nixpkgs.nixlore.dev>
In-Reply-To: <593522@nixpkgs.nixlore.dev>
References: <593522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593522/commits/7d72c5b22c2f8fabe64025dd02270ad00dd4f515
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsasl/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gs/gsasl/package.nix b/pkgs/by-name/gs/gsasl/package.nix
index c34d638c5163..da9c23501f4b 100644
--- a/pkgs/by-name/gs/gsasl/package.nix
+++ b/pkgs/by-name/gs/gsasl/package.nix
@@ -16,11 +16,17 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-/uNsZqwS0y078pp7Na2PREt5lv42m52l02/WrmScaOs=";
   };
 
+  nativeBuildInputs = [
+    libkrb5 # for krb5-config
+  ];
+
   buildInputs = [
     libidn
     libkrb5
   ];
 
+  strictDeps = true;
+
   configureFlags = [ "--with-gssapi-impl=mit" ];
 
   preCheck = ''
