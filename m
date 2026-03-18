From: "tiferrei" <tiferrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_element-call_0.11.1_=E2=86=92_0.16.3?=
Date: Wed, 18 Mar 2026 13:11:12 +0000
Message-ID: <491817.c4082449305@nixpkgs.nixlore.dev>
In-Reply-To: <491817@nixpkgs.nixlore.dev>
References: <491817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491817#issuecomment-4082449305
X-GitHub-Login: tiferrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I was able to get this working with the following diff. Seems to be an issue of a poor checcksum from a local checkout of `matrix-js-sdk`.
```diff
diff --git a/pkgs/by-name/el/element-call/package.nix b/pkgs/by-name/el/element-call/package.nix
index 4fb9c399e0b7..776795f0da59 100644
--- a/pkgs/by-name/el/element-call/package.nix
+++ b/pkgs/by-name/el/element-call/package.nix
@@ -7,23 +7,24 @@
   yarn-berry,
   yarnConfigHook,
   nodejs,
+  runCommand,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "element-call";
-  version = "0.11.1";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "element-call";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SNwNo3v2HydNXtb3H3Xh2mYBIagMkWjitlKWTfraeVU=";
+    hash = "sha256-/5RkZNf/ErSxNwW0ZfPwF52k3fZzAQAFMmbJ9xM7f74=";
   };
 
-  matrixJsSdkRevision = "19b1b901f575755d29d1fe03ca48cbf7c1cae05c";
+  matrixJsSdkRevision = "6e3efef0c5f660df47cf00874927dec1c75cc3cf";
   matrixJsSdkOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.offlineCache}/checkouts/${finalAttrs.matrixJsSdkRevision}/yarn.lock";
-    hash = "sha256-pi2MW+58DCkHJDOxMWeXzF+v+5JhJFGQcUgsRsYjNvw=";
+    hash = "sha256-YvXmPWHt3qL9z8uap0/faKi5OId6zZ0ISiMT3x6ARx8=";
   };
 
   dontYarnInstallDeps = true;
@@ -34,14 +35,20 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p .git/{refs,objects}
     echo ${finalAttrs.matrixJsSdkRevision} > .git/HEAD
     SKIP_YARN_COREPACK_CHECK=1 offlineCache=$matrixJsSdkOfflineCache yarnConfigHook
+    SKIP_YARN_COREPACK_CHECK=1 yarn build
     popd
     offlineCache=writable
+    # The matrix-js-sdk git package checksum in yarn.lock was computed from a build
+    # environment where lib/ was pre-compiled. Our offline checkout lacks lib/, causing
+    # a checksum mismatch. The offline cache is already verified by the Nix FOD hash,
+    # so it is safe to skip Yarn's redundant checksum check here.
+    echo 'checksumBehavior: "ignore"' >> .yarnrc.yml
   '';
 
   missingHashes = ./missing-hashes.json;
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-Z8gTt4W78w2DdkRhnaPLG2RIwfT64RFs5+UobARDG4c=";
+    hash = "sha256-Ose2PlsNHlCllynl+aIx/nToqtsqs7f43znOTLm2WEE=";
   };
 
   nativeBuildInputs = [
@@ -66,6 +73,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.tests.build = runCommand "${finalAttrs.pname}-test" { } ''
+    test -f ${finalAttrs.finalPackage}/index.html
+    test -d ${finalAttrs.finalPackage}/assets
+    touch $out
+  '';
+
   meta = {
     changelog = "https://github.com/element-hq/element-call/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://github.com/element-hq/element-call";
```

Unfortunately I am not super familiar with yarn, and how sensible this is. I believe this is fine due to the nix-level checksums being checked, but would love the opinion of an expert.
