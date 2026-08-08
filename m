From: "Kevin Menard" <kevin@nirvdrum.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] truffleruby: add package-specific meta attributes
Date: Sat, 08 Aug 2026 20:01:17 +0000
Message-ID: <550585.patch.d706ab42d230@nixpkgs.nixlore.dev>
In-Reply-To: <550585@nixpkgs.nixlore.dev>
References: <550585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550585/commits/d706ab42d23097ea6cf2f37b01eb73bd65992d51
X-GitHub-Login: nirvdrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The TruffleRuby derivation relied entirely on the meta defaults supplied by buildGraalvmProduct, which are written for GraalJS. As a result the package advertised the generic GraalVM homepage, a description of "High-Performance Polyglot VM (Product: truffleruby)", the GraalVM umbrella license set, and, most visibly, mainProgram = "js" -- so nix run and similar tooling pointed at a binary the package does not even install.

Override those attributes with values that describe TruffleRuby itself. The license list is the upstream one from LICENCE.md rather than the GraalVM set, since TruffleRuby is offered under any one of EPL 2.0, GPL 2.0 only, or LGPL 2.1 only. The remaining inherited attributes (platforms, sourceProvenance, and teams) are still correct and are deliberately left to flow through from graalvm-ce.

Also add nirvdrum as a maintainer. This is additive alongside the inherited GraalVM CE team, which continues to be notified of changes.
---
 .../community-edition/truffleruby/default.nix     | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/compilers/graalvm/community-edition/truffleruby/default.nix b/pkgs/development/compilers/graalvm/community-edition/truffleruby/default.nix
index 659645be2551..c3d11d9ce2aa 100644
--- a/pkgs/development/compilers/graalvm/community-edition/truffleruby/default.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/truffleruby/default.nix
@@ -38,4 +38,19 @@ graalvmPackages.buildGraalvmProduct {
       ''
     }
   '';
+
+  meta = {
+    description = "High-performance implementation of Ruby built on GraalVM";
+    homepage = "https://truffleruby.dev/";
+    mainProgram = "ruby";
+    maintainers = with lib.maintainers; [ nirvdrum ];
+
+    license =
+      with lib.licenses;
+      OR [
+        epl20
+        gpl2Only
+        lgpl21Only
+      ];
+  };
 }
