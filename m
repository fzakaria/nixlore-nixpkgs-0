From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_pkl_0.29.1_=E2=86=92_0.30.0?=
Date: Fri, 27 Feb 2026 11:07:44 +0000
Message-ID: <462850.c3972284348@nixpkgs.nixlore.dev>
In-Reply-To: <462850@nixpkgs.nixlore.dev>
References: <462850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462850#issuecomment-3972284348
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried applying a patch over 0.31.0 where I ran `./gradlew updateDependencyLocks`

suspiciously, the changes involving msgpack-core, although the version was unchanged, still present some differences

```
$ grep '[-+]org.msgpack:msgpack-core:' ./pkgs/by-name/pk/pkl/0001-fix-updateDependencyLocks.patch 
-org.msgpack:msgpack-core:0.9.8=compileClasspath
+org.msgpack:msgpack-core:0.9.8=compileClasspath,implementationDependenciesMetadata,runtimeClasspath,testCompileClasspath,testImplementationDependenciesMetadata,testRuntimeClasspath
-org.msgpack:msgpack-core:0.9.8=compileClasspath,pklCodegenJava,runtimeClasspath,testCompileClasspath,testRuntimeClasspath
+org.msgpack:msgpack-core:0.9.8=compileClasspath,implementationDependenciesMetadata,pklCodegenJava,runtimeClasspath,testCompileClasspath,testImplementationDependenciesMetadata,testRuntimeClasspath
-org.msgpack:msgpack-core:0.9.8=compileClasspath,pklCodegenKotlin,pklConfigJava,runtimeClasspath,testCompileClasspath,testRuntimeClasspath
+org.msgpack:msgpack-core:0.9.8=compileClasspath,implementationDependenciesMetadata,pklCodegenKotlin,runtimeClasspath,testCompileClasspath,testImplementationDependenciesMetadata,testRuntimeClasspath
```

with the patch, `$(nix-build -A pkl.mitmCache.updateScript)` works
