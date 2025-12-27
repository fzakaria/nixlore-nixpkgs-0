From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchNpmDeps may need some fixes for nodejs 24
Date: Sat, 27 Dec 2025 10:38:43 +0000
Message-ID: <474535.c3693894856@nixpkgs.nixlore.dev>
In-Reply-To: <474535@nixpkgs.nixlore.dev>
References: <474535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474535#issuecomment-3693894856
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The warnings are not related, but they can probably be fixed by:

```patch
diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
index d954bb010df2..390f03c09bc1 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
@@ -14,10 +14,10 @@ npmConfigHook() {
     echo "Configuring npm"

     export HOME="$TMPDIR"
-    export npm_config_nodedir="@nodeSrc@"
-    export npm_config_node_gyp="@nodeGyp@"
-    export npm_config_arch="@npmArch@"
-    export npm_config_platform="@npmPlatform@"
+    export npm_package_config_node_gyp_nodedir="@nodeSrc@"
+    export npm_package_config_node_gyp="@nodeGyp@"
+    export npm_package_config_node_gyp_arch="@npmArch@"
+    export npm_package_config_node_gyp_platform="@npmPlatform@"

     if [ -z "${npmDeps-}" ]; then
         echo
```

But this causes a mass rebuild because gtk4 and some other libraries are affected.
