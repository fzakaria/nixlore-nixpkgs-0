From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olvid: drop stale CA keystore of unused bundled runtime
Date: Fri, 23 Oct 2026 11:40:51 +0000
Message-ID: <577809.patch.886fb4aa01b7@nixpkgs.nixlore.dev>
In-Reply-To: <577809@nixpkgs.nixlore.dev>
References: <577809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577809/commits/886fb4aa01b710c8ca4a9e941b32077d0f64b1b8
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ol/olvid/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ol/olvid/package.nix b/pkgs/by-name/ol/olvid/package.nix
index 6d38d72ff70e..0f3bfd798174 100644
--- a/pkgs/by-name/ol/olvid/package.nix
+++ b/pkgs/by-name/ol/olvid/package.nix
@@ -97,6 +97,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     install -dm755 "$out/lib"
     tar -xf "$src" -C "$out/lib" --strip-components 4 olvid/lib/runtime/lib/
+    # The app runs on jdk21, not this bundled runtime; drop its stale CA keystore
+    rm "$out/lib/security/cacerts"
 
     install -dm755 "$out/bin"
     makeBinaryWrapper ${jdk21}/bin/java $out/bin/${repo} \
