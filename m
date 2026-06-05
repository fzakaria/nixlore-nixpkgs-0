From: "amusingimpala75" <69653100+amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] angle: fix pkg-config path string interpolation
Date: Fri, 05 Jun 2026 21:54:47 +0000
Message-ID: <528602.patch.6fe092add31a@nixpkgs.nixlore.dev>
In-Reply-To: <528602@nixpkgs.nixlore.dev>
References: <528602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528602/commits/6fe092add31ac9a4a208325a2b927c4bd6859cfe
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/angle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/angle/package.nix b/pkgs/by-name/an/angle/package.nix
index a7920e4b0e94..ea19de2455bc 100644
--- a/pkgs/by-name/an/angle/package.nix
+++ b/pkgs/by-name/an/angle/package.nix
@@ -146,7 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/lib/pkgconfig
 
-    cat > $out/lib/pkgconfig/angle.pc <<EOF
+    cat > $out/lib/pkgconfig/angle.pc <<'EOF'
     prefix=${placeholder "out"}
     exec_prefix=''${prefix}
     libdir=''${prefix}/lib
