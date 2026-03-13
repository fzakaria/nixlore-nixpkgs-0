From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: 1.18.1 -> 1.19.2, fix 2 CVEs
Date: Fri, 13 Mar 2026 21:42:30 +0000
Message-ID: <499542.c4058146034@nixpkgs.nixlore.dev>
In-Reply-To: <499542@nixpkgs.nixlore.dev>
References: <499542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499542#issuecomment-4058146034
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to mount a vault I get the following error:

```
Error Code C94V:VSSR:VSSR
java.lang.IllegalStateException: No fuse library found at expected path
	at org.cryptomator.frontend.fuse@6.0.1/org.cryptomator.frontend.fuse.mount.LinuxFuseMountProvider$LinuxFuseMountBuilder.lambda$mount$2(LinuxFuseMountProvider.java:129)
	at java.base/java.util.Optional.orElseThrow(Optional.java:403)
	at org.cryptomator.frontend.fuse@6.0.1/org.cryptomator.frontend.fuse.mount.LinuxFuseMountProvider$LinuxFuseMountBuilder.mount(LinuxFuseMountProvider.java:129)
	at org.cryptomator.desktop@1.19.1/org.cryptomator.common.mount.Mounter.mount(Mounter.java:173)
	at org.cryptomator.desktop@1.19.1/org.cryptomator.common.vaults.Vault.unlock(Vault.java:187)
	at org.cryptomator.desktop@1.19.1/org.cryptomator.ui.keyloading.KeyLoadingStrategy.use(KeyLoadingStrategy.java:109)
	at org.cryptomator.desktop@1.19.1/org.cryptomator.ui.unlock.UnlockWorkflow.call(UnlockWorkflow.java:82)
	at org.cryptomator.desktop@1.19.1/org.cryptomator.ui.unlock.UnlockWorkflow.call(UnlockWorkflow.java:37)
	at javafx.graphics/javafx.concurrent.Task$TaskCallable.call(Task.java:1407)
	at java.base/java.util.concurrent.FutureTask.run(FutureTask.java:328)
	at java.base/java.util.concurrent.CompletableFuture$UniAccept.tryFire(CompletableFuture.java:739)
	at java.base/java.util.concurrent.CompletableFuture$Completion.run(CompletableFuture.java:503)
	at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1090)
	at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:614)
	at java.base/java.lang.Thread.run(Thread.java:1474)

```
