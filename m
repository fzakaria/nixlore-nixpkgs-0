From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: 3.2.16 -> 3.2.17
Date: Sun, 24 May 2026 11:45:29 +0000
Message-ID: <523579.r4352386681@nixpkgs.nixlore.dev>
In-Reply-To: <523579@nixpkgs.nixlore.dev>
References: <523579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523579#pullrequestreview-4352386681
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently unable to launch any games due to the wrapper files not being able to be copied correctly. The launcher just hangs when clicking on any of the games. Could you verify if this is also the case for you? 

In the end they aren't going to work anyway but the launcher still expects them to be there. This patch below fixed the issue for me and allowed me to use the launcher as expected.

```patch
diff --git a/src/pages/Splash.vue b/src/pages/Splash.vue
index a3d16f16..36d77fb1 100644
--- a/src/pages/Splash.vue
+++ b/src/pages/Splash.vue
@@ -188,8 +188,8 @@ async function ensureWrapperInGameFolder(wrapperName: WrapperScript) {
         if (await FsProvider.instance.exists(path.join(PathResolver.MOD_ROOT, wrapperName))) {
             await FsProvider.instance.unlink(path.join(PathResolver.MOD_ROOT, wrapperName));
         }
-        const wrapperFileResult = await fetch(ProtocolProvider.getPublicAssetUrl(`/${wrapperName}`)).then(res => res.arrayBuffer());
-        const wrapperFileContent = Buffer.from(wrapperFileResult);
+        const wrapperFilePath = path.join(staticsDirectory, wrapperName);
+        const wrapperFileContent = await FsProvider.instance.readFile(wrapperFilePath);
         await FsProvider.instance.writeFile(path.join(PathResolver.MOD_ROOT, wrapperName), wrapperFileContent);
         await FsProvider.instance.writeFile(path.join(PathResolver.MOD_ROOT, wrapperName), wrapperFileContent);
     }
```
