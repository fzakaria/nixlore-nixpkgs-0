From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] warpgate: fix build with openapi-generator 7.24
Date: Tue, 21 Jul 2026 02:05:37 +0000
Message-ID: <544044.patch.da7b2a24fa51@nixpkgs.nixlore.dev>
In-Reply-To: <544044@nixpkgs.nixlore.dev>
References: <544044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544044/commits/da7b2a24fa51d9d1eacbee1eacb6587fd9f6b406
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openapi-generator-cli removed "moduleResolution": "node" from the
generated typescript-fetch tsconfig. With Warpgate's config, TypeScript
then fails to find Node packages and directory imports.

Pass Node resolution explicitly when compiling each generated client.
Compile both CommonJS and ES module outputs, since the generated package
advertises both and Vite selects the ES module entry.

https://github.com/OpenAPITools/openapi-generator/commit/d70d82a3eeac75952011c7211c563145753e2a73

Assisted-by: Codex gpt-5.6-sol xhigh
---
 pkgs/by-name/wa/warpgate/web-ui-package-json.patch | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/warpgate/web-ui-package-json.patch b/pkgs/by-name/wa/warpgate/web-ui-package-json.patch
index 4799dea3dd1b..973c19a97f8b 100644
--- a/pkgs/by-name/wa/warpgate/web-ui-package-json.patch
+++ b/pkgs/by-name/wa/warpgate/web-ui-package-json.patch
@@ -1,5 +1,5 @@
 diff --git a/package.json b/package.json
-index 54125c3..6942dfb 100644
+index 0f1d768..c070a59 100644
 --- a/package.json
 +++ b/package.json
 @@ -12,8 +12,8 @@
@@ -8,8 +8,8 @@ index 54125c3..6942dfb 100644
      "openapi:schema:admin": "cargo run -p warpgate-admin > src/admin/lib/openapi-schema.json",
 -    "openapi:client:gateway": "openapi-generator-cli generate -g typescript-fetch -i src/gateway/lib/openapi-schema.json -o src/gateway/lib/api-client -p npmName=warpgate-gateway-api-client -p useSingleRequestParameter=true && cd src/gateway/lib/api-client && npm i typescript@5 && npm i && npx tsc --target esnext --module esnext && rm -rf src tsconfig.json",
 -    "openapi:client:admin": "openapi-generator-cli generate -g typescript-fetch -i src/admin/lib/openapi-schema.json -o src/admin/lib/api-client -p npmName=warpgate-admin-api-client -p useSingleRequestParameter=true && cd src/admin/lib/api-client && npm i typescript@5 && npm i && npx tsc --target esnext --module esnext && rm -rf src tsconfig.json",
-+    "openapi:client:gateway": "openapi-generator-cli generate -g typescript-fetch -i src/gateway/lib/openapi-schema.json -o src/gateway/lib/api-client -p npmName=warpgate-gateway-api-client -p useSingleRequestParameter=true && ln -sr node_modules src/gateway/lib/api-client/node_modules && cd src/gateway/lib/api-client && npx tsc --target esnext --module esnext && rm -rf src tsconfig.json",
-+    "openapi:client:admin": "openapi-generator-cli generate -g typescript-fetch -i src/admin/lib/openapi-schema.json -o src/admin/lib/api-client -p npmName=warpgate-admin-api-client -p useSingleRequestParameter=true && ln -sr node_modules src/admin/lib/api-client/node_modules && cd src/admin/lib/api-client && npx tsc --target esnext --module esnext && rm -rf src tsconfig.json",
++    "openapi:client:gateway": "openapi-generator-cli generate -g typescript-fetch -i src/gateway/lib/openapi-schema.json -o src/gateway/lib/api-client -p npmName=warpgate-gateway-api-client -p useSingleRequestParameter=true && ln -sr node_modules src/gateway/lib/api-client/node_modules && cd src/gateway/lib/api-client && npx tsc --target esnext --moduleResolution node && npx tsc -p tsconfig.esm.json --target esnext --moduleResolution node && rm -rf src tsconfig.json tsconfig.esm.json",
++    "openapi:client:admin": "openapi-generator-cli generate -g typescript-fetch -i src/admin/lib/openapi-schema.json -o src/admin/lib/api-client -p npmName=warpgate-admin-api-client -p useSingleRequestParameter=true && ln -sr node_modules src/admin/lib/api-client/node_modules && cd src/admin/lib/api-client && npx tsc --target esnext --moduleResolution node && npx tsc -p tsconfig.esm.json --target esnext --moduleResolution node && rm -rf src tsconfig.json tsconfig.esm.json",
      "openapi:tests-sdk": "openapi-generator-cli generate -g python -i src/admin/lib/openapi-schema.json -o ../tests/api_sdk",
      "openapi": "npm run openapi:schema:admin && npm run openapi:schema:gateway && npm run openapi:client:admin && npm run openapi:client:gateway"
    },
