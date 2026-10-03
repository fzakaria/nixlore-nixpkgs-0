From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metals: set required vm options
Date: Sat, 03 Oct 2026 02:13:57 +0000
Message-ID: <569638.r5398529205@nixpkgs.nixlore.dev>
In-Reply-To: <569638@nixpkgs.nixlore.dev>
References: <569638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569638#pullrequestreview-5398529205
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, this fixes a real regression. Built on x86_64-linux and checked against current master:

Since metals 1.6.8 (scalameta/metals#8357 swapped QDox for javac internals), Java source indexing in our wrapper dies with:

```
java.lang.IllegalAccessError: class scala.meta.internal.mtags.JavacMtags (in unnamed module)
cannot access class com.sun.tools.javac.util.Context (in module jdk.compiler)
because module jdk.compiler does not export com.sun.tools.javac.util to unnamed module
```

Calling the indexer on the packaged classpath reproduces it on master, and with the flags from this PR it indexes the file fine. So nixpkgs metals has been unable to index Java sources since the 1.6.7 -> 1.6.8 bump (0ede4d7c4f44). coursier's `apps` repo needed the same fix for its metals launcher (https://github.com/coursier/apps/blob/main/apps/resources/metals.json).

Optional, non-blocking: a cheap guard in `installCheckPhase` so a future refactor of the wrappers can't silently drop the flags again:

```diff
     $out/bin/metals --version | grep -q "${finalAttrs.version}"
     $out/bin/metals-mcp --version | grep -q "${finalAttrs.version}"
 
+    # metals indexes java sources through javac internals, which throw
+    # IllegalAccessError unless the wrappers open up jdk.compiler
+    grep -q -- '--add-exports=jdk.compiler/' $out/bin/metals
+    grep -q -- '--add-exports=jdk.compiler/' $out/bin/metals-mcp
+
     runHook postInstallCheck
```

With this on top of the PR the build passes, and dropping `$requiredVmOpts` from the wrappers makes it fail.

LGTM either way.

---

Assisted-by: Claude Code (Claude Opus 5.5). It helped with the investigation, the reproduction, the install check and the drafting of this review. I reviewed the findings and the check before posting.

Reviewed-by: agilesteel <agilesteel@users.noreply.github.com>
