From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] models-dev: init at 0-unstable-2025-07-14
Date: Sat, 19 Jul 2025 19:43:51 +0000
Message-ID: <426698.c3092536975@nixpkgs.nixlore.dev>
In-Reply-To: <426698@nixpkgs.nixlore.dev>
References: <426698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426698#issuecomment-3092536975
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've identified the root cause of the build failure. The current build script works fine with Bun 1.2.18+ but fails on 1.2.13 because it's looking for a file that doesn't exist with the expected name.
```ts
let html = await Bun.file("./dist/index.html").text(); // This line fails in 1.2.13
```
However, there's a behavioral difference between Bun versions:

**Bun 1.2.13:** HTML entrypoints get content hashes appended → `index.html` becomes `index-pq8vj7za.html` in `./dist`
**Bun 1.2.18:** HTML entrypoints preserve original filenames → `index.html` remains `index.html` in `./dist`

Unfortunately, I couldn't locate a corresponding entry in the Bun changelog that explicitly documents this HTML naming behavior change.

**Question:** @mdaniels5757 Should I add a compatibility patch specifically for this backport to handle both naming conventions, or would you prefer a different approach?

The following patch fixes the issue by renaming `index-<hash>.html` to `index.html`
```diff
diff --git i/packages/web/script/build.ts w/packages/web/script/build.ts
index 9bdcdb3..e9ce1c9 100755
--- i/packages/web/script/build.ts
+++ w/packages/web/script/build.ts
@@ -14,6 +14,13 @@ for await (const file of new Bun.Glob("./public/*").scan()) {
   await Bun.write(file.replace("./public/", "./dist/"), Bun.file(file));
 }
 
+const distFiles = await fs.readdir("./dist");
+const htmlFile = distFiles.find(file => file.startsWith("index-") && file.endsWith(".html"));
+
+if (htmlFile) {
+  await fs.rename(`./dist/${htmlFile}`, "./dist/index.html");
+}
+
 let html = await Bun.file("./dist/index.html").text();
 html = html.replace("<!--static-->", Rendered);
 await Bun.write("./dist/index.html", html);
```
