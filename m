From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: 9.2.0 -> 9.3.3
Date: Wed, 18 Nov 2026 22:51:59 +0000
Message-ID: <576696.c6993986146@nixpkgs.nixlore.dev>
In-Reply-To: <576696@nixpkgs.nixlore.dev>
References: <576696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576696#issuecomment-6993986146
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this port. I'm using the PR head (`be40ac3`) for a large Bzlmod workspace on NixOS (ROS 2 from source, rules_rs, hermetic LLVM). Tests now run in `linux-sandbox` and pass. I found one more hardcoded `/bin/bash` that the current patches miss:

`BashCommandConstructor.commandAsScript` handles a `run_shell` command that is too long for a command line by writing it to `<target>.run_shell_N.sh` with a fixed shebang:
```java
// src/main/java/com/google/devtools/build/lib/analysis/BashCommandConstructor.java:46 (9.3.2)
String scriptFileContents = "#!/bin/bash\n" + command;
```
I hit it with rules_rs' `cargo_manifest` aspect over a large crate hub (zenoh-c's dependencies). 31 of 38 test targets failed to build. With the shebang pointed at Nix's bash, all 38 pass.

A one-hunk addition to `patches/default_bash.patch` reuses the existing `@defaultBash@` substitution:
```diff
diff --git a/src/main/java/com/google/devtools/build/lib/analysis/BashCommandConstructor.java b/src/main/java/com/google/devtools/build/lib/analysis/BashCommandConstructor.java
--- a/src/main/java/com/google/devtools/build/lib/analysis/BashCommandConstructor.java
+++ b/src/main/java/com/google/devtools/build/lib/analysis/BashCommandConstructor.java
@@ -43,7 +43,7 @@
   @Override
   public Artifact commandAsScript(RuleContext ruleContext, String command) {
     String scriptFileName = ruleContext.getTarget().getName() + scriptNameSuffix;
-    String scriptFileContents = "#!/bin/bash\n" + command;
+    String scriptFileContents = "#!@defaultBash@\n" + command;
     return FileWriteAction.createFile(
         ruleContext, scriptFileName, scriptFileContents, /*executable=*/ true);
   }
```
(It applies cleanly to the 9.3.2 source.) What I actually verified is the equivalent `overrideAttrs` on this PR's `bazel_9`:
```nix
bazel_9.overrideAttrs (old: {
  postPatch = (old.postPatch or "") + ''
    substituteInPlace src/main/java/com/google/devtools/build/lib/analysis/BashCommandConstructor.java \
      --replace-fail '"#!/bin/bash\n"' '"#!${bash}/bin/bash\n"'
  '';
})
```
Happy to leave this as a follow-up if you'd rather keep this PR to the version bump. Upstream, using the class's own `shellPath` (i.e. `--shell_executable`) for the shebang would probably be the cleaner fix.
