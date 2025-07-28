From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ERR_PNPM_NO_OFFLINE_TARBALL for various PNPM packages
Date: Mon, 28 Jul 2025 18:42:45 +0000
Message-ID: <426636.c3128502680@nixpkgs.nixlore.dev>
In-Reply-To: <426636@nixpkgs.nixlore.dev>
References: <426636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426636#issuecomment-3128502680
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found out that this is a fix that works as well, so it is specifically the call to patchShebangs on the node_modules that break things:
```
〉git diff @ pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
diff --git a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
index a9fc3050435b..cf07f74831b2 100644
--- a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
+++ b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
@@ -69,11 +69,6 @@ pnpmConfigHook() {
         exit 1
     fi

-
-    echo "Patching scripts"
-
-    patchShebangs node_modules/{*,.*}
-
     if [ -n "${pnpmRoot-}" ]; then
       popd
     fi
```

I have tried to compare the outputs by trimming everything away except the node_modules, but couldn't spot any difference, but I have been juggling a lot, so might have done the comparison wrong. This is where I'm currently at.

So something with the refactoring caused the patchShebangs call to produce a different output that caused pnpm to fail for only some dependencies.
