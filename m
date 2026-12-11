From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] pulseaudio-ctl: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:20:50 +0000
Message-ID: <600698.patch.e187e8ad5712@nixpkgs.nixlore.dev>
In-Reply-To: <600698@nixpkgs.nixlore.dev>
References: <600698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600698/commits/e187e8ad57125b919c5fb29cb1bae38ce1797d5d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulseaudio-ctl/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pu/pulseaudio-ctl/package.nix b/pkgs/by-name/pu/pulseaudio-ctl/package.nix
index 562f623f0080..a632dc8d4f5e 100644
--- a/pkgs/by-name/pu/pulseaudio-ctl/package.nix
+++ b/pkgs/by-name/pu/pulseaudio-ctl/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   makeWrapper,
+  bashNonInteractive,
   bc,
   dbus,
   gawk,
@@ -41,8 +42,14 @@ stdenv.mkDerivation {
       --replace '$0' ${pname}
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebang of the wrapped pulseaudio-ctl
+  buildInputs = [ bashNonInteractive ];
+
   postFixup = ''
     wrapProgram $out/bin/${pname} \
       --prefix PATH : ${path}
