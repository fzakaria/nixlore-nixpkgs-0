From: "benalleng" <benalleng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: some buttons not working because JavaFX version
Date: Fri, 09 Jan 2026 17:45:47 +0000
Message-ID: <475932.c3729951908@nixpkgs.nixlore.dev>
In-Reply-To: <475932@nixpkgs.nixlore.dev>
References: <475932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475932#issuecomment-3729951908
X-GitHub-Login: benalleng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing the shell here and unfortunately it seems like it is not working still.

when trying to create the wallet it still fails.

Error:
```
WARNING: A restricted method in java.lang.System has been called
WARNING: java.lang.System::load has been called by com.sun.jna.Native in module com.sparrowwallet.merged.module (file:/nix/store/4sjb3sg53nv32d8fwfzlzn7y2r91mmwr-sparrow-2.3.1/lib/com.sparrowwallet.merged.module/)
WARNING: Use --enable-native-access=com.sparrowwallet.merged.module to avoid a warning for callers in this module
WARNING: Restricted methods will be blocked in a future release unless native access is enabled

2026-01-09 12:41:39,383 ERROR Exception in thread "JavaFX Application Thread"
java.lang.NoClassDefFoundError: Could not initialize class org.jdbi.v3.core.statement.internal.JfrSupport
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.core.statement.SqlStatement.internalExecute(Unknown Source)
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.core.result.ResultProducers.lambda$returningUpdateCount$0(Unknown Source)
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.core.statement.Update.execute(Unknown Source)
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.core.statement.Update.execute(Unknown Source)
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.sqlobject.statement.internal.SqlUpdateHandler.lambda$configureReturner$2(Unknown Source)
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.sqlobject.statement.internal.CustomizingStatementHandler.invoke(Unknown Source)
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.sqlobject.statement.internal.SqlUpdateHandler.invoke(Unknown Source)
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.core.extension.ExtensionMetadata$ExtensionHandlerInvoker.lambda$invoke$0(Unknown Source)
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.core.AbstractHandleSupplier.invokeInContext(Unknown Source)
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.core.extension.ExtensionMetadata$ExtensionHandlerInvoker.call(Unknown Source)
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.core.extension.ExtensionMetadata$ExtensionHandlerInvoker.invoke(Unknown Source)
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.core.extension.ExtensionFactoryDelegate.lambda$attach$0(Unknown Source)
        at jdk.proxy2/jdk.proxy2.$Proxy38.setSchema(Unknown Source)
        at com.sparrowwallet.sparrow/com.sparrowwallet.sparrow.io.db.WalletDao.addWallet(Unknown Source)
        at java.base/java.lang.invoke.MethodHandle.invokeWithArguments(MethodHandle.java:735)
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.core.internal.exceptions.Unchecked.lambda$function$4(Unknown Source)
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.core.extension.ExtensionHandler.lambda$createForMethodHandle$4(Unknown Source)
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.core.extension.ExtensionMetadata$ExtensionHandlerInvoker.lambda$invoke$0(Unknown Source)
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.core.AbstractHandleSupplier.invokeInContext(Unknown Source)
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.core.extension.ExtensionMetadata$ExtensionHandlerInvoker.call(Unknown Source)
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.core.extension.ExtensionMetadata$ExtensionHandlerInvoker.invoke(Unknown Source)
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.core.extension.ExtensionFactoryDelegate.lambda$attach$0(Unknown Source)
        at jdk.proxy2/jdk.proxy2.$Proxy38.addWallet(Unknown Source)
        at com.sparrowwallet.sparrow/com.sparrowwallet.sparrow.io.db.DbPersistence.lambda$cleanAndAddWallet$8(Unknown Source)
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.core.HandleConsumer.lambda$asCallback$0(Unknown Source)
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.core.Jdbi.withHandle(Unknown Source)
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.core.Jdbi.useHandle(Unknown Source)
        at com.sparrowwallet.sparrow/com.sparrowwallet.sparrow.io.db.DbPersistence.cleanAndAddWallet(Unknown Source)
        at com.sparrowwallet.sparrow/com.sparrowwallet.sparrow.io.db.DbPersistence.storeWallet(Unknown Source)
        at com.sparrowwallet.sparrow/com.sparrowwallet.sparrow.io.Storage.saveWallet(Unknown Source)
        at com.sparrowwallet.sparrow/com.sparrowwallet.sparrow.AppController.lambda$addImportedWallet$50(Unknown Source)
        at javafx.base/com.sun.javafx.event.CompositeEventHandler.dispatchBubblingEvent(CompositeEventHandler.java:86)
        at javafx.base/com.sun.javafx.event.EventHandlerManager.dispatchBubblingEvent(EventHandlerManager.java:232)
        at javafx.base/com.sun.javafx.event.EventHandlerManager.dispatchBubblingEvent(EventHandlerManager.java:189)
        at javafx.base/com.sun.javafx.event.BasicEventDispatcher.dispatchEvent(BasicEventDispatcher.java:58)
        at javafx.base/com.sun.javafx.event.EventDispatchChainImpl.dispatchEvent(EventDispatchChainImpl.java:114)
        at javafx.base/com.sun.javafx.event.EventUtil.fireEventImpl(EventUtil.java:74)
        at javafx.base/com.sun.javafx.event.EventUtil.fireEvent(EventUtil.java:54)
        at javafx.base/javafx.event.Event.fireEvent(Event.java:199)
        at javafx.graphics/javafx.concurrent.EventHelper.fireEvent(EventHelper.java:219)
        at javafx.graphics/javafx.concurrent.Service.fireEvent(Service.java:813)
        at javafx.graphics/javafx.concurrent.Service.lambda$new$2(Service.java:545)
        at javafx.base/com.sun.javafx.binding.ExpressionHelper$SingleChange.fireValueChangedEvent(ExpressionHelper.java:192)
        at javafx.base/com.sun.javafx.binding.ExpressionHelper.fireValueChangedEvent(ExpressionHelper.java:91)
        at javafx.base/javafx.beans.property.ObjectPropertyBase.fireValueChangedEvent(ObjectPropertyBase.java:106)
        at javafx.base/javafx.beans.property.ObjectPropertyBase.markInvalid(ObjectPropertyBase.java:113)
        at javafx.base/javafx.beans.property.ObjectPropertyBase$Listener.invalidated(ObjectPropertyBase.java:234)
        at javafx.base/com.sun.javafx.binding.ExpressionHelper$SingleInvalidation.fireValueChangedEvent(ExpressionHelper.java:147)
        at javafx.base/com.sun.javafx.binding.ExpressionHelper.fireValueChangedEvent(ExpressionHelper.java:91)
        at javafx.base/javafx.beans.property.ObjectPropertyBase.fireValueChangedEvent(ObjectPropertyBase.java:106)
        at javafx.base/javafx.beans.property.ObjectPropertyBase.markInvalid(ObjectPropertyBase.java:113)
        at javafx.base/javafx.beans.property.ObjectPropertyBase.set(ObjectPropertyBase.java:147)
        at javafx.graphics/javafx.concurrent.Task.setState(Task.java:697)
        at javafx.graphics/javafx.concurrent.Task$TaskCallable.lambda$call$1(Task.java:1418)
        at javafx.graphics/com.sun.javafx.application.PlatformImpl.lambda$runLater$4(PlatformImpl.java:424)
        at javafx.graphics/com.sun.glass.ui.InvokeLaterDispatcher$Future.run(InvokeLaterDispatcher.java:95)
        at javafx.graphics/com.sun.glass.ui.gtk.GtkApplication._runLoop(Native Method)
        at javafx.graphics/com.sun.glass.ui.gtk.GtkApplication.lambda$runLoop$1(GtkApplication.java:240)
        at java.base/java.lang.Thread.run(Thread.java:1474)
Caused by: java.lang.ExceptionInInitializerError: Exception java.lang.IllegalAccessError: superclass access check failed: class org.jdbi.v3.core.statement.JdbiStatementEvent (in module com.sparrowwallet.merged.module) cannot access class jdk.jfr.Event (in module jdk.jfr) because module com.sparrowwallet.merged.module does not read module jdk.jfr [in thread "JavaFX Application Thread"]
        at java.base/java.lang.ClassLoader.defineClass1(Native Method)
        at java.base/java.lang.ClassLoader.defineClass(ClassLoader.java:962)
        at java.base/java.lang.ClassLoader.defineClass(ClassLoader.java:1039)
        at java.base/java.security.SecureClassLoader.defineClass(SecureClassLoader.java:176)
        at java.base/jdk.internal.loader.BuiltinClassLoader.defineClass(BuiltinClassLoader.java:735)
        at java.base/jdk.internal.loader.BuiltinClassLoader.findClassInModuleOrNull(BuiltinClassLoader.java:678)
        at java.base/jdk.internal.loader.BuiltinClassLoader.loadClassOrNull(BuiltinClassLoader.java:604)
        at java.base/jdk.internal.loader.BuiltinClassLoader.loadClass(BuiltinClassLoader.java:578)
        at java.base/java.lang.ClassLoader.loadClass(ClassLoader.java:490)
        at com.sparrowwallet.merged.module@2.3.1/org.jdbi.v3.core.statement.internal.JfrSupport.<clinit>(Unknown Source)
        ... 59 common frames omitted
```
