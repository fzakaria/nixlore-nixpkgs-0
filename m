From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: upgrade to zulu25
Date: Fri, 03 Oct 2025 14:00:36 +0000
Message-ID: <444844.c3365793890@nixpkgs.nixlore.dev>
In-Reply-To: <444844@nixpkgs.nixlore.dev>
References: <444844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444844#issuecomment-3365793890
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream had to revert from JDK 25 back to JDK 22 for sparrow 2.3.0. jpackage issues.

I tried  sparrow 2.3.0 with zulu 24, but it didn't work:
```
2025-10-03 08:19:17,176 ERROR Error Opening Wallet
java.lang.NoClassDefFoundError: Could not initialize class org.jdbi.v3.core.statement.internal.JfrSupport
	at com.sparrowwallet.merged.module@2.3.0/org.jdbi.v3.core.statement.SqlStatement.internalExecute(Unknown Source)
	at com.sparrowwallet.merged.module@2.3.0/org.jdbi.v3.core.result.ResultProducers.lambda$returningUpdateCount$0(Unknown Source)
	at com.sparrowwallet.merged.module@2.3.0/org.jdbi.v3.core.statement.Update.execute(Unknown Source)
	at com.sparrowwallet.merged.module@2.3.0/org.jdbi.v3.core.statement.Update.execute(Unknown Source)
	at com.sparrowwallet.merged.module@2.3.0/org.jdbi.v3.sqlobject.statement.internal.SqlUpdateHandler.lambda$configureReturner$2(Unknown Source)
	at com.sparrowwallet.merged.module@2.3.0/org.jdbi.v3.sqlobject.statement.internal.CustomizingStatementHandler.invoke(Unknown Source)
	at com.sparrowwallet.merged.module@2.3.0/org.jdbi.v3.sqlobject.statement.internal.SqlUpdateHandler.invoke(Unknown Source)
	at com.sparrowwallet.merged.module@2.3.0/org.jdbi.v3.core.extension.ExtensionMetadata$ExtensionHandlerInvoker.lambda$invoke$0(Unknown Source)
	at com.sparrowwallet.merged.module@2.3.0/org.jdbi.v3.core.AbstractHandleSupplier.invokeInContext(Unknown Source)
	at com.sparrowwallet.merged.module@2.3.0/org.jdbi.v3.core.extension.ExtensionMetadata$ExtensionHandlerInvoker.call(Unknown Source)
	at com.sparrowwallet.merged.module@2.3.0/org.jdbi.v3.core.extension.ExtensionMetadata$ExtensionHandlerInvoker.invoke(Unknown Source)
	at com.sparrowwallet.merged.module@2.3.0/org.jdbi.v3.core.extension.ExtensionFactoryDelegate.lambda$attach$0(Unknown Source)
	at jdk.proxy2/jdk.proxy2.$Proxy28.setSchema(Unknown Source)
	at com.sparrowwallet.sparrow/com.sparrowwallet.sparrow.io.db.WalletDao.getMainWallet(Unknown Source)
	at java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)
	at com.sparrowwallet.merged.module@2.3.0/org.jdbi.v3.core.internal.exceptions.Unchecked.lambda$function$4(Unknown Source)
	at com.sparrowwallet.merged.module@2.3.0/org.jdbi.v3.core.extension.ExtensionHandler.lambda$createForMethodHandle$4(Unknown Source)
	at com.sparrowwallet.merged.module@2.3.0/org.jdbi.v3.core.extension.ExtensionMetadata$ExtensionHandlerInvoker.lambda$invoke$0(Unknown Source)
	at com.sparrowwallet.merged.module@2.3.0/org.jdbi.v3.core.AbstractHandleSupplier.invokeInContext(Unknown Source)
	at com.sparrowwallet.merged.module@2.3.0/org.jdbi.v3.core.extension.ExtensionMetadata$ExtensionHandlerInvoker.call(Unknown Source)
	at com.sparrowwallet.merged.module@2.3.0/org.jdbi.v3.core.extension.ExtensionMetadata$ExtensionHandlerInvoker.invoke(Unknown Source)
	at com.sparrowwallet.merged.module@2.3.0/org.jdbi.v3.core.extension.ExtensionFactoryDelegate.lambda$attach$0(Unknown Source)
	at jdk.proxy2/jdk.proxy2.$Proxy28.getMainWallet(Unknown Source)
	at com.sparrowwallet.sparrow/com.sparrowwallet.sparrow.io.db.DbPersistence.lambda$loadWallet$0(Unknown Source)
	at com.sparrowwallet.merged.module@2.3.0/org.jdbi.v3.core.Jdbi.withHandle(Unknown Source)
	at com.sparrowwallet.sparrow/com.sparrowwallet.sparrow.io.db.DbPersistence.loadWallet(Unknown Source)
	at com.sparrowwallet.sparrow/com.sparrowwallet.sparrow.io.db.DbPersistence.loadWallet(Unknown Source)
	at com.sparrowwallet.sparrow/com.sparrowwallet.sparrow.io.Storage.loadEncryptedWallet(Unknown Source)
	at com.sparrowwallet.sparrow/com.sparrowwallet.sparrow.io.Storage$LoadWalletService$1.call(Unknown Source)
	at com.sparrowwallet.sparrow/com.sparrowwallet.sparrow.io.Storage$LoadWalletService$1.call(Unknown Source)
	at javafx.graphics/javafx.concurrent.Task$TaskCallable.call(Task.java:1388)
	at java.base/java.util.concurrent.FutureTask.run(FutureTask.java:328)
	at javafx.graphics/javafx.concurrent.Service.lambda$executeTask$4(Service.java:714)
	at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1095)
	at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:619)
	at java.base/java.lang.Thread.run(Thread.java:1447)
Caused by: java.lang.ExceptionInInitializerError: Exception java.lang.IllegalAccessError: superclass access check failed: class org.jdbi.v3.core.statement.JdbiStatementEvent (in module com.sparrowwallet.merged.module) cannot access class jdk.jfr.Event (in module jdk.jfr) because module com.sparrowwallet.merged.module does not read module jdk.jfr [in thread "Thread-6"]
	at java.base/java.lang.ClassLoader.defineClass1(Native Method)
	at java.base/java.lang.ClassLoader.defineClass(ClassLoader.java:962)
	at java.base/java.lang.ClassLoader.defineClass(ClassLoader.java:1039)
	at java.base/java.security.SecureClassLoader.defineClass(SecureClassLoader.java:164)
	at java.base/jdk.internal.loader.BuiltinClassLoader.defineClass(BuiltinClassLoader.java:735)
	at java.base/jdk.internal.loader.BuiltinClassLoader.findClassInModuleOrNull(BuiltinClassLoader.java:678)
	at java.base/jdk.internal.loader.BuiltinClassLoader.loadClassOrNull(BuiltinClassLoader.java:604)
	at java.base/jdk.internal.loader.BuiltinClassLoader.loadClass(BuiltinClassLoader.java:578)
	at java.base/java.lang.ClassLoader.loadClass(ClassLoader.java:490)
	at com.sparrowwallet.merged.module@2.3.0/org.jdbi.v3.core.statement.internal.JfrSupport.<clinit>(Unknown Source)
	... 36 common frames omitted
```
I then tried it using the bundled JDK, and it worked. I have that package here: https://github.com/emmanuelrosa/btc-clients-nix/blob/master/pkgs/sparrow/default.nix

See if that works for ARM64. If so, I think this is the way we should go, at least for now. That way we have a better chance at getting the update into NixOS 25.11.
