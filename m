From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: 0.29.1 -> 0.31.1
Date: Wed, 11 Mar 2026 07:23:11 +0000
Message-ID: <494791.c4037047135@nixpkgs.nixlore.dev>
In-Reply-To: <494791@nixpkgs.nixlore.dev>
References: <494791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494791#issuecomment-4037047135
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@typedrat the builds work on this PR's head, 59804f227a10122171005ba276c2a3092382b5dc
```console
$ git fetch origin pull/494791/head
$ git switch FETCH_HEAD --detach
$ nix-build -A pkl
/nix/store/8jrqdw6wcqdkgsqcwidj7z2f4hkvkjc9-pkl-0.31.0
```

same for the PR's merge, 6bf16b5d0baef787c9ba0546c6d23930ca5fe055
```console
$ git fetch origin pull/494791/merge
$ git switch FETCH_HEAD --detach
$ nix-build -A pkl
/nix/store/8jrqdw6wcqdkgsqcwidj7z2f4hkvkjc9-pkl-0.31.0
```

the derivation is the same

which commit did you use?

for reference, this is what I found when looking for `kotlin-dsl` in `deps.json`
```console
$ grep -F kotlin-dsl ./pkgs/by-name/pk/pkl/deps.json
  "org/gradle/kotlin#gradle-kotlin-dsl-plugins/6.5.2": {
  "org/gradle/kotlin/kotlin-dsl#org.gradle.kotlin.kotlin-dsl.gradle.plugin/6.5.2": {
```

and this is what changed when I reran `$(nix-build -A pkl.mitmCache.updateScript)`
```diff
diff --git a/pkgs/by-name/pk/pkl/deps.json b/pkgs/by-name/pk/pkl/deps.json
index f1dd7dae7fcd..fea350f97f97 100644
--- a/pkgs/by-name/pk/pkl/deps.json
+++ b/pkgs/by-name/pk/pkl/deps.json
@@ -43,8 +43,8 @@
   "www.jetbrains.com/intellij-repository/snapshots/com/jetbrains/intellij/java/java-compiler-ant-tasks/maven-metadata": {
    "xml": {
     "groupId": "com.jetbrains.intellij.java",
-    "lastUpdated": "20260308123057",
-    "release": "261.22158.67"
+    "lastUpdated": "20260310162149",
+    "release": "261.22158.85"
    }
   }
  },
```
