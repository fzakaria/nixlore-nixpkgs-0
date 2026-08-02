From: "chudchudchud" <chudchudchud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.goland: unresponsive on x86_64-linux
Date: Sun, 02 Aug 2026 16:59:16 +0000
Message-ID: <548480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548480
X-GitHub-Login: chudchudchud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

`jetbrains.goland` is unresponsive when running on Wayland with the following error:
```
Exception in thread "DefaultDispatcher-worker-23" java.lang.UnsatisfiedLinkError: 'long org.jetbrains.skia.BitmapKt._nMake()'
        at org.jetbrains.skia.BitmapKt._nMake(Native Method)
        at org.jetbrains.skia.BitmapKt.access$_nMake(Bitmap.kt:1)
        at org.jetbrains.skia.Bitmap.<init>(Bitmap.kt:43)
        at org.jetbrains.skiko.swing.SoftwareSwingPainter.<init>(SoftwareSwingPainter.kt:20)
        at org.jetbrains.skiko.swing.LinuxOpenGLSwingRedrawer.<init>(LinuxOpenGLSwingRedrawer.kt:16)
        at org.jetbrains.skiko.swing.SwingRedrawerKt.createSwingRedrawer(SwingRedrawer.kt:43)
        at org.jetbrains.skiko.swing.SkiaSwingLayer.redrawerManager$lambda$0(SkiaSwingLayer.kt:70)
        at org.jetbrains.skiko.redrawer.RedrawerManager.findNextWorkingRenderApi(RedrawerManager.kt:33)
        at org.jetbrains.skiko.swing.SkiaSwingLayer.init(SkiaSwingLayer.kt:99)
        at org.jetbrains.skiko.swing.SkiaSwingLayer.addNotify(SkiaSwingLayer.kt:94)
        at androidx.compose.ui.scene.skia.SwingSkiaLayerComponent$hierarchyRoot$1.addNotify(SwingSkiaLayerComponent.desktop.kt:58)
        at java.desktop/java.awt.Container.addImpl(Container.java:1146)
        at java.desktop/javax.swing.JLayeredPane.addImpl(JLayeredPane.java:233)
        at java.desktop/java.awt.Container.add(Container.java:438)
        at androidx.compose.ui.awt.ComposePanel.add(ComposePanel.desktop.kt:276)
        at androidx.compose.ui.scene.ComposeSceneMediator.<init>(ComposeSceneMediator.desktop.kt:398)
        at androidx.compose.ui.scene.ComposeSceneMediator.<init>(ComposeSceneMediator.desktop.kt:118)
        at androidx.compose.ui.scene.ComposeContainer.<init>(ComposeContainer.desktop.kt:132)
        at androidx.compose.ui.scene.ComposeContainer.<init>(ComposeContainer.desktop.kt:82)
        at androidx.compose.ui.awt.ComposePanel.createComposeContainer(ComposePanel.desktop.kt:302)
        at androidx.compose.ui.awt.ComposePanel.addNotify(ComposePanel.desktop.kt:287)
        at java.desktop/java.awt.Container.addNotify(Container.java:2791)
        at java.desktop/javax.swing.JComponent.addNotify(JComponent.java:4853)
        at org.jetbrains.jewel.bridge.JewelComposePanelWrapper.addNotify(JewelComposePanelWrapper.kt:247)
        at java.desktop/java.awt.Container.addNotify(Container.java:2791)
        at java.desktop/javax.swing.JComponent.addNotify(JComponent.java:4853)
        at java.desktop/java.awt.Container.addImpl(Container.java:1146)
        at java.desktop/java.awt.Container.add(Container.java:997)
        at com.intellij.openapi.fileEditor.impl.EditorCompositePanel.setComponent(EditorComposite.kt:1128)
        at com.intellij.openapi.fileEditor.impl.EditorComposite.setEditorComponent(EditorComposite.kt:584)
        at com.intellij.openapi.fileEditor.impl.EditorComposite.setEditorComponentInEdt$lambda$0(EditorComposite.kt:493)
        at com.intellij.openapi.application.WriteIntentReadAction.lambda$run$0(WriteIntentReadAction.java:24)
        at com.intellij.openapi.application.ThrowableComputableToLambda.invoke(coroutines.kt:351)
        at com.intellij.platform.locking.impl.NestedLocksThreadingSupport.runWriteIntentReadAction(NestedLocksThreadingSupport.kt:710)
        at com.intellij.openapi.application.impl.ApplicationImpl.runWriteIntentReadAction(ApplicationImpl.java:1218)
        at com.intellij.openapi.application.WriteIntentReadAction.computeThrowable(WriteIntentReadAction.java:55)
        at com.intellij.openapi.application.WriteIntentReadAction.run(WriteIntentReadAction.java:23)
        at com.intellij.openapi.fileEditor.impl.EditorComposite.setEditorComponentInEdt(EditorComposite.kt:491)
        at com.intellij.openapi.fileEditor.impl.EditorComposite.access$setEditorComponentInEdt(EditorComposite.kt:157)
        at com.intellij.openapi.fileEditor.impl.EditorComposite$applyFileEditorsInEdtWithSpans$fileEditorWithProviderToSelect$1.invokeSuspend(EditorComposite.kt:443)
        at com.intellij.openapi.fileEditor.impl.EditorComposite$applyFileEditorsInEdtWithSpans$fileEditorWithProviderToSelect$1.invoke(EditorComposite.kt)
        at com.intellij.openapi.fileEditor.impl.EditorComposite$applyFileEditorsInEdtWithSpans$fileEditorWithProviderToSelect$1.invoke(EditorComposite.kt)
        at kotlinx.coroutines.intrinsics.UndispatchedKt.startUndspatched(Undispatched.kt:67)
        at kotlinx.coroutines.intrinsics.UndispatchedKt.startUndispatchedOrReturn(Undispatched.kt:43)
        at kotlinx.coroutines.BuildersKt__Builders_commonKt.withContext(Builders.common.kt:165)
        at kotlinx.coroutines.BuildersKt.withContext(Unknown Source)
        at com.intellij.platform.diagnostic.telemetry.impl.TracerKt.span(tracer.kt:62)
        at com.intellij.platform.diagnostic.telemetry.impl.TracerKt.span$default(tracer.kt:55)
        at com.intellij.openapi.fileEditor.impl.EditorComposite.applyFileEditorsInEdtWithSpans(EditorComposite.kt:442)
        at com.intellij.openapi.fileEditor.impl.EditorComposite.access$applyFileEditorsInEdtWithSpans(EditorComposite.kt:157)
        at com.intellij.openapi.fileEditor.impl.EditorComposite$handleModel$3$1.invokeSuspend(EditorComposite.kt:330)
        at kotlin.coroutines.jvm.internal.BaseContinuationImpl.resumeWith(ContinuationImpl.kt:34)
        at kotlinx.coroutines.DispatchedTask.run(DispatchedTask.kt:100)
        at com.intellij.openapi.application.impl.EdtCoroutineDispatcher.dispatch$run(EdtCoroutineDispatcher.kt:46)
        at com.intellij.openapi.application.TransactionGuardImpl$2.run(TransactionGuardImpl.java:231)
        at com.intellij.openapi.application.impl.NonBlockingFlushQueue.runNextEvent$lambda$1$1$0(NonBlockingFlushQueue.kt:329)
        at com.intellij.openapi.progress.impl.CoreProgressManager.computePrioritized(CoreProgressManager.java:941)
        at com.intellij.openapi.application.impl.NonBlockingFlushQueue.runNextEvent$lambda$1$1(NonBlockingFlushQueue.kt:328)
        at com.intellij.concurrency.ThreadContext.resetThreadContext(threadContext.kt:295)
        at com.intellij.openapi.application.impl.NonBlockingFlushQueue.runNextEvent$lambda$1(NonBlockingFlushQueue.kt:325)
        at com.intellij.platform.locking.impl.NestedLocksThreadingSupport.tryRunWriteIntentReadAction(NestedLocksThreadingSupport.kt:753)
        at com.intellij.openapi.application.impl.NonBlockingFlushQueue.runNextEvent(NonBlockingFlushQueue.kt:321)
        at com.intellij.openapi.application.impl.NonBlockingFlushQueue.flushNow(NonBlockingFlushQueue.kt:299)
        at com.intellij.openapi.application.impl.NonBlockingFlushQueue.FLUSH_NOW$lambda$0(NonBlockingFlushQueue.kt:158)
        at java.desktop/java.awt.event.InvocationEvent.dispatch(InvocationEvent.java:323)
        at java.desktop/java.awt.EventQueue.dispatchEventImpl(EventQueue.java:732)
        at java.desktop/java.awt.EventQueue.dispatchEvent(EventQueue.java:711)
        at com.intellij.ide.IdeEventQueue.defaultDispatchEvent(IdeEventQueue.kt:731)
        at com.intellij.ide.IdeEventQueue._dispatchEvent(IdeEventQueue.kt:584)
        at com.intellij.ide.IdeEventQueue.dispatchEvent$lambda$0$0$0(IdeEventQueue.kt:384)
        at com.intellij.ide.IdeEventQueueKt.performActivity$lambda$0(IdeEventQueue.kt:1122)
        at com.intellij.openapi.application.TransactionGuardImpl.performActivity(TransactionGuardImpl.java:106)
        at com.intellij.ide.IdeEventQueueKt.performActivity(IdeEventQueue.kt:1122)
        at com.intellij.ide.IdeEventQueue.dispatchEvent$lambda$0(IdeEventQueue.kt:382)
        at com.intellij.ide.IdeEventQueue.dispatchEvent(IdeEventQueue.kt:422)
        at java.desktop/java.awt.EventDispatchThread.pumpOneEventForFilters(EventDispatchThread.java:207)
        at java.desktop/java.awt.EventDispatchThread.pumpEventsForFilter(EventDispatchThread.java:128)
        at java.desktop/java.awt.EventDispatchThread.pumpEventsForHierarchy(EventDispatchThread.java:117)
        at java.desktop/java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:113)
        at java.desktop/java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:105)
        at java.desktop/java.awt.EventDispatchThread.run(EventDispatchThread.java:92)
        Suppressed: kotlinx.coroutines.internal.DiagnosticCoroutineContextException: [Kernel@ibj3vb9q1oplfpbe0nnl, Rete(abortOnError=false, commands=capacity=2147483647,data=[onReceive], reteState=kotlinx.coroutines.flow.StateFlowImpl@55b7a4e0, dbSource=ReteDbSource(reteState=kotlinx.coroutines.flow.StateFlowImpl@55b7a4e0)), DbSourceContextElement(kernel Kernel@ibj3vb9q1oplfpbe0nnl), ComponentManager(ProjectImpl@1035308434), ModalityState.ANY, ClientId(value=Host), CoroutineName(EditorComposite model flow), EditorComposite model flow, StandaloneCoroutine{Cancelling}@4f1fcfb9, Dispatchers.Default]
```
I tried to launch another JetBrains IDE (Intellij IDEA), it worked well without any errors.

### Steps to reproduce

1. Install `jetbrains.goland` on NixOS with Wayland
2. Run `goland`
3. IDE launches, but cannot be used.

### Expected behaviour

GoLand should be functional, similar to `jetbrains.idea` and every other IDEs.

### Screenshots

https://github.com/user-attachments/assets/991979cb-44e0-41c7-a86c-c2262794f0f6

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.40, NixOS, 26.05 (Yarara), 26.05.20260731.5b4f72e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/86byf0qaz7f0vgj7x4km4zc9q446skd0-source`

### Notify maintainers

@tymscar @leona-ya @theCapypara @jamesward

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/548480
