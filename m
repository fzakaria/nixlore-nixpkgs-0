From: "HeroBrine1st" <HeroBrine1st@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.idea-oss: 2025.3.4 -> 2026.2.1
Date: Sun, 25 Oct 2026 20:36:54 +0000
Message-ID: <552610.c6402920243@nixpkgs.nixlore.dev>
In-Reply-To: <552610@nixpkgs.nixlore.dev>
References: <552610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552610#issuecomment-6402920243
X-GitHub-Login: HeroBrine1st
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite fine :-(
For me, commit button doesn't work - class cast exception:

Exception
```
2026-10-25 11:54:51,759 [1356442] SEVERE - #c.i.v.c.AbstractCommitWorkflow - class com.intellij.vcs.changes.viewModel.LocalChangesViewProxy$scheduleRefreshNow$1 cannot be cast to class kotlin.jvm.functions.Function1 (com.intellij.vcs.changes.viewModel.LocalChangesViewProxy$scheduleRefreshNow$1 is in unnamed module of loader com.intellij.ide.plugins.cl.PluginClassLoader @7b8b781d; kotlin.jvm.functions.Function1 is in unnamed module of loader com.intellij.util.lang.PathClassLoader @7f63425a)
java.lang.ClassCastException: class com.intellij.vcs.changes.viewModel.LocalChangesViewProxy$scheduleRefreshNow$1 cannot be cast to class kotlin.jvm.functions.Function1 (com.intellij.vcs.changes.viewModel.LocalChangesViewProxy$scheduleRefreshNow$1 is in unnamed module of loader com.intellij.ide.plugins.cl.PluginClassLoader @7b8b781d; kotlin.jvm.functions.Function1 is in unnamed module of loader com.intellij.util.lang.PathClassLoader @7f63425a)
	at com.intellij.vcs.changes.viewModel.LocalChangesViewProxy.scheduleRefreshNow(LocalChangesViewProxy.kt:50)
	at com.intellij.vcs.commit.ChangesViewCommitPanel.refreshChangesViewBeforeCommit(ChangesViewCommitPanel.kt:143)
	at com.intellij.vcs.commit.ChangesViewCommitWorkflowHandler$refreshLocalChanges$2.invokeSuspend(ChangesViewCommitWorkflowHandler.kt:314)
```
My agent (Pi + Qwen3.8 FN) concluded this is the fix:
```diff
--- a/platform/vcs-impl/src/com/intellij/vcs/changes/viewModel/LocalChangesViewProxy.kt
+++ b/platform/vcs-impl/src/com/intellij/vcs/changes/viewModel/LocalChangesViewProxy.kt
@@ -47,7 +47,11 @@
   }
 
   override fun scheduleRefreshNow(callback: Runnable?) {
-    panel.scheduleRefreshNow(if (callback == null) null else callback::run)
+    if (callback == null) {
+      panel.scheduleRefreshNow(null)
+    } else {
+      panel.scheduleRefreshNow { callback.run() }
+    }
   }
 
   override fun scheduleDelayedRefresh() {
```
Applied like that:
```nix
# pkgs-jetbrains-oss is nixpkgs instance of flake input locked to this PR
pkgs-jetbrains-oss.jetbrains.idea-oss.overrideAttrs (final: prev: {
  src = prev.src.overrideAttrs (final: prev: {
    patches = (prev.patches or [ ]) ++ [ ./suspend-conversion.patch ];
  });
});
```
Since java.lang.Runnable is a functional interface but not a function type, passing it as reference requires wrapping, but instead it tries to cast it. I didn't look closely, but according to QFN, the problem is Kotlin compiler - they use 2.4.20, this PR uses 2.3.X. It's possible maven dependencies use newer compiler, but anyway this is pretty weird - Kotlin always preserved both forward and backward compatibility. If this PR really uses different Kotlin compiler, IMO it needs to align, then this patch won't be required and it may fix more hidden issues.

So long (1 day), this is the only issue for me.

---

[This fix](https://github.com/NixOS/nixpkgs/issues/513296#issuecomment-4501937665) is still required too. I think it's one-line patch too of course, just noting.
UPD: I didn't try to remove that fix though, so if PR has it already applied I'm very sorry :-)
