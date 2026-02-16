From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: 153 -> 154.3
Date: Mon, 16 Feb 2026 19:28:44 +0000
Message-ID: <488275.r3810214537@nixpkgs.nixlore.dev>
In-Reply-To: <488275@nixpkgs.nixlore.dev>
References: <488275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488275#pullrequestreview-3810214537
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Would appreciate these 2 changes. I tested the build like this. Not sure if the patches are coming through correctly in the new github review interface, so here's just a plain git diff:
```patch
diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix
index 35279d58e1..41f7f40767 100644
--- a/pkgs/by-name/mi/mindustry/package.nix
+++ b/pkgs/by-name/mi/mindustry/package.nix
@@ -100,6 +100,7 @@
     # Ensure the prebuilt shared objects don't accidentally get shipped
     rm -r Arc/natives/natives-*/libs/*
     rm -r Arc/backends/backend-*/libs/*
+    rm -f Arc/arc-core/unsafe/unsafe.jar
 
     cd Mindustry
 
@@ -149,6 +150,10 @@
 
   buildPhase = ''
     runHook preBuild
+
+    pushd ../Arc
+    gradle :arc-core:recompileUnsafe
+    popd
   ''
   + lib.optionalString enableServer ''
     gradle server:dist

```
</details
