From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adriconf: fix build with c23
Date: Sat, 27 Dec 2025 16:10:33 +0000
Message-ID: <474589.patch.3445576d9209@nixpkgs.nixlore.dev>
In-Reply-To: <474589@nixpkgs.nixlore.dev>
References: <474589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474589/commits/3445576d92090f3bca3a2822abfe3096189a2792
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adriconf/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ad/adriconf/package.nix b/pkgs/by-name/ad/adriconf/package.nix
index 521d3b40e557..9577c178a2b9 100644
--- a/pkgs/by-name/ad/adriconf/package.nix
+++ b/pkgs/by-name/ad/adriconf/package.nix
@@ -28,6 +28,12 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-0XTsYeS4tNAnGhuJ81fmjHhFS6fVq1lirui5b+ojxTQ=";
   };
 
+  # fix build with c23
+  #    error: 'uint16_t' does not name a type
+  postPatch = ''
+    sed -i '1i #include <cstdint>' adriconf/ValueObject/GPUInfo.h
+  '';
+
   nativeBuildInputs = [
     cmake
     gettext # msgfmt
