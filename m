From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/tests/modules.sh: Test types.nullOr mixed value error
Date: Fri, 29 May 2026 10:29:17 +0000
Message-ID: <525519.patch.4a0627b1a3af@nixpkgs.nixlore.dev>
In-Reply-To: <525519@nixpkgs.nixlore.dev>
References: <525519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525519/commits/4a0627b1a3aff3c83b77cfacafed11ff787a30f2
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh        | 3 +++
 lib/tests/modules/types.nix | 4 ++++
 2 files changed, 7 insertions(+)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 4eb86ddd4962..94f6502a42be 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -226,6 +226,9 @@ checkConfigError 'In attrTag, each tag value must be an option, but tag int was
 # types
 checkConfigOutput '"ok"' config.assertions ./types.nix
 
+# types.nullOr
+checkConfigError 'The option .nullableValue\.mixed. is defined both null and not null, in .* and .*\.' config.nullableValue.mixed ./types.nix
+
 # types.pathInStore
 checkConfigOutput '".*/store/0lz9p8xhf89kb1c1kk6jxrzskaiygnlh-bash-5.2-p15.drv"' config.pathInStore.ok1 ./types.nix
 checkConfigOutput '".*/store/0fb3ykw9r5hpayd05sr0cizwadzq1d8q-bash-5.2-p15"' config.pathInStore.ok2 ./types.nix
diff --git a/lib/tests/modules/types.nix b/lib/tests/modules/types.nix
index 6b11defbae36..64a3cfa4abb6 100644
--- a/lib/tests/modules/types.nix
+++ b/lib/tests/modules/types.nix
@@ -60,6 +60,10 @@ in
     };
     nullableValue.list = [ { bar = [ 1 ]; } ]; # list
     nullableValue.lambda = x: x; # Error
+    nullableValue.mixed = lib.mkMerge [
+      null
+      "foo"
+    ]; # Error
 
     # serializableValueWith { nullable = false; }
     structuredValue.null = null; # Error
