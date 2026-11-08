From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elogind: fixup fhs path assumption
Date: Sun, 08 Nov 2026 02:49:08 +0000
Message-ID: <584807.patch.ecabc1d218ee@nixpkgs.nixlore.dev>
In-Reply-To: <584807@nixpkgs.nixlore.dev>
References: <584807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584807/commits/ecabc1d218ee85c1c62bc86413dc5231eaf93c95
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elogind/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/el/elogind/package.nix b/pkgs/by-name/el/elogind/package.nix
index 2353b50efeea..d3d653d9e9a7 100644
--- a/pkgs/by-name/el/elogind/package.nix
+++ b/pkgs/by-name/el/elogind/package.nix
@@ -86,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace meson.build --replace-fail "install_emptydir(elogindstatedir)" ""
+    substituteInPlace meson.build --replace-fail "bindir / 'pkttyagent'" "'${system}/bin/pkttyagent'"
   ''
   + lib.optionalString (!enableSystemd) ''
     substituteInPlace ./rules.d/71-seat.rules.in --replace-fail "{{BINDIR}}/udevadm" "${eudev}/bin/udevadm"
