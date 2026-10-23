From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frostwire-bin: drop unused bundled JRE
Date: Fri, 23 Oct 2026 11:42:06 +0000
Message-ID: <577810.patch.0e9b68bb85af@nixpkgs.nixlore.dev>
In-Reply-To: <577810@nixpkgs.nixlore.dev>
References: <577810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577810/commits/0e9b68bb85afb62d52cbed083978adcaa537c966
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/fr/frostwire-bin/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fr/frostwire-bin/package.nix b/pkgs/by-name/fr/frostwire-bin/package.nix
index 168a9525ae60..f00f0c45dc6d 100644
--- a/pkgs/by-name/fr/frostwire-bin/package.nix
+++ b/pkgs/by-name/fr/frostwire-bin/package.nix
@@ -23,6 +23,9 @@ stdenv.mkDerivation rec {
     mkdir -p $out/share/java
     mv $(ls */*.jar) $out/share/java
 
+    # The launcher runs the nixpkgs jre, so drop the unused bundled JRE and its stale CA keystore
+    rm -r $out/share/java/jre
+
     makeWrapper $out/share/java/frostwire $out/bin/frostwire \
       --prefix PATH : ${jre}/bin \
       --prefix LD_LIBRARY_PATH : $out/share/java \
