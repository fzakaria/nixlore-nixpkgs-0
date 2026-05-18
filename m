From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npmConfigHook: export npmDeps so build works with `__structuredAttrs = true`
Date: Mon, 18 May 2026 22:58:06 +0000
Message-ID: <521751.patch.ed47274f4776@nixpkgs.nixlore.dev>
In-Reply-To: <521751@nixpkgs.nixlore.dev>
References: <521751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521751/commits/ed47274f4776268f6684ebec9933abe9e7482796
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/build-npm-package/hooks/npm-config-hook.sh             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
index 5962f22b572e..ebae18558444 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
@@ -28,6 +28,8 @@ npmConfigHook() {
         exit 1
     fi
 
+    export npmDeps
+
     if [[ -e "$npmDeps/.fetcher-version" ]]; then
       local -r fetcherVersion=$(cat "$npmDeps/.fetcher-version")
     else
