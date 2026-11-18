From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smithy-cli: 1.72.1 -> 1.75.0
Date: Wed, 18 Nov 2026 19:39:38 +0000
Message-ID: <589277.c6989484797@nixpkgs.nixlore.dev>
In-Reply-To: <589277@nixpkgs.nixlore.dev>
References: <589277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589277#issuecomment-6989484797
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, not sure why GHA `aarch64-darwin` build is failing (looks like a Gradle daemon local networking error?). I have it working locally (kept getting no capacity for GHA AArch64 macOS runners when using `nixpkgs-review-gha`).

`nix-info -m`

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.7.3`
 - multi-user?: `yes`
 - sandbox: `no`
   - Needs to be off for this package or else we hit https://github.com/NixOS/nix/issues/16613.
 - version: `nix-env (Determinate Nix 3.24.1) 2.35.3`
 - nixpkgs: `/nix/store/02h6ym8j8qvxpjps56n9gx4gxqpg26a0-source`

`nix log /nix/store/nd5h3ycszggx457dmhlsvzqghsh4bhsv-smithy-cli-1.75.0.drv`
```
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/6njxvf0pm12nildgsfwf0sibacsglw6z-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
/nix/var/nix/builds/nix-94655-3093784159/tmp.0wnWoOHqrk /nix/var/nix/builds/nix-94655-3093784159/source
/nix/var/nix/builds/nix-94655-3093784159/source
Certificate was added to keystore
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }

Welcome to Gradle 9.9.1!

Here are the highlights of this release:
 - Performance improvements for Kotlin DSL compilation
 - Test filtering for non-method JUnit Platform tests
 - Wrapper settings preserved on upgrade
 - Predefined groups in the Problems API

For more details see https://docs.gradle.org/9.9.1/release-notes.html

To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/9.9.1/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
Daemon will be stopped at the end of the build 
> Task :buildSrc:checkKotlinCompilerVersion
> Task :buildSrc:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :buildSrc:generateExternalPluginSpecBuilders
> Task :buildSrc:extractPrecompiledScriptPluginPlugins
> Task :buildSrc:generateScriptPluginAdapters
> Task :buildSrc:pluginDescriptors
> Task :buildSrc:processResources
> Task :buildSrc:compilePluginsBlocks
> Task :buildSrc:generatePrecompiledScriptPluginAccessors

> Task :buildSrc:compileKotlin
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.fuzz-test-conventions.gradle.kts:11:17 'fun provideDelegate(thisRef: Any?, property: KProperty<*>): ExistingDomainObjectDelegate<CapturedType(out SourceSet)>' is deprecated. Use 'val element = getByName(name)' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.fuzz-test-conventions.gradle.kts:11:17 'val <T : Any, U : NamedDomainObjectCollection<out T>> U.getting: NamedDomainObjectCollectionDelegateProvider<out T>' is deprecated. Use 'val element = getByName(name)' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.fuzz-test-conventions.gradle.kts:11:17 'fun <T> ExistingDomainObjectDelegate<out T>.getValue(receiver: Any?, property: KProperty<*>): T' is deprecated. Use the named() API instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.fuzz-test-conventions.gradle.kts:12:17 'fun provideDelegate(thisRef: Any?, property: KProperty<*>): ExistingDomainObjectDelegate<CapturedType(out SourceSet)>' is deprecated. Use 'val element = getByName(name)' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.fuzz-test-conventions.gradle.kts:12:17 'val <T : Any, U : NamedDomainObjectCollection<out T>> U.getting: NamedDomainObjectCollectionDelegateProvider<out T>' is deprecated. Use 'val element = getByName(name)' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.fuzz-test-conventions.gradle.kts:12:17 'fun <T> ExistingDomainObjectDelegate<out T>.getValue(receiver: Any?, property: KProperty<*>): T' is deprecated. Use the named() API instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.integ-test-conventions.gradle.kts:4:17 'fun provideDelegate(thisRef: Any?, property: KProperty<*>): ExistingDomainObjectDelegate<CapturedType(out SourceSet)>' is deprecated. Use 'val element = getByName(name)' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.integ-test-conventions.gradle.kts:4:17 'val <T : Any, U : NamedDomainObjectCollection<out T>> U.getting: NamedDomainObjectCollectionDelegateProvider<out T>' is deprecated. Use 'val element = getByName(name)' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.integ-test-conventions.gradle.kts:4:17 'fun <T> ExistingDomainObjectDelegate<out T>.getValue(receiver: Any?, property: KProperty<*>): T' is deprecated. Use the named() API instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.integ-test-conventions.gradle.kts:5:17 'fun provideDelegate(thisRef: Any?, property: KProperty<*>): ExistingDomainObjectDelegate<CapturedType(out SourceSet)>' is deprecated. Use 'val element = getByName(name)' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.integ-test-conventions.gradle.kts:5:17 'val <T : Any, U : NamedDomainObjectCollection<out T>> U.getting: NamedDomainObjectCollectionDelegateProvider<out T>' is deprecated. Use 'val element = getByName(name)' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.integ-test-conventions.gradle.kts:5:17 'fun <T> ExistingDomainObjectDelegate<out T>.getValue(receiver: Any?, property: KProperty<*>): T' is deprecated. Use the named() API instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.java-conventions.gradle.kts:40:23 'fun <U : Task> RegisteringDomainObjectDelegateProviderWithTypeAndAction<out TaskContainer, U>.provideDelegate(receiver: Any?, property: KProperty<*>): ExistingDomainObjectDelegate<TaskProvider<U>>' is deprecated. Use 'val task = tasks.register<Type>(name) { }' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.java-conventions.gradle.kts:40:23 'fun <T : Any, C : PolymorphicDomainObjectContainer<T>, U : T> C.registering(type: KClass<U>, action: U.() -> Unit): RegisteringDomainObjectDelegateProviderWithTypeAndAction<out C, U>' is deprecated. Use 'val element = register<Type>(name) { }' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.java-conventions.gradle.kts:40:23 'fun <T> ExistingDomainObjectDelegate<out T>.getValue(receiver: Any?, property: KProperty<*>): T' is deprecated. Use the named() API instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.java-conventions.gradle.kts:66:23 'fun <U : Task> RegisteringDomainObjectDelegateProviderWithTypeAndAction<out TaskContainer, U>.provideDelegate(receiver: Any?, property: KProperty<*>): ExistingDomainObjectDelegate<TaskProvider<U>>' is deprecated. Use 'val task = tasks.register<Type>(name) { }' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.java-conventions.gradle.kts:66:23 'fun <T : Any, C : PolymorphicDomainObjectContainer<T>, U : T> C.registering(type: KClass<U>, action: U.() -> Unit): RegisteringDomainObjectDelegateProviderWithTypeAndAction<out C, U>' is deprecated. Use 'val element = register<Type>(name) { }' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.java-conventions.gradle.kts:66:23 'fun <T> ExistingDomainObjectDelegate<out T>.getValue(receiver: Any?, property: KProperty<*>): T' is deprecated. Use the named() API instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.publishing-conventions.gradle.kts:78:44 'fun <U : Task> RegisteringDomainObjectDelegateProviderWithTypeAndAction<out TaskContainer, U>.provideDelegate(receiver: Any?, property: KProperty<*>): ExistingDomainObjectDelegate<TaskProvider<U>>' is deprecated. Use 'val task = tasks.register<Type>(name) { }' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.publishing-conventions.gradle.kts:78:44 'fun <T : Any, C : PolymorphicDomainObjectContainer<T>, U : T> C.registering(type: KClass<U>, action: U.() -> Unit): RegisteringDomainObjectDelegateProviderWithTypeAndAction<out C, U>' is deprecated. Use 'val element = register<Type>(name) { }' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.publishing-conventions.gradle.kts:78:44 'fun <T> ExistingDomainObjectDelegate<out T>.getValue(receiver: Any?, property: KProperty<*>): T' is deprecated. Use the named() API instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.smithy-format-conventions.gradle.kts:15:54 'fun provideDelegate(thisRef: Any?, property: KProperty<*>): ExistingDomainObjectDelegate<Configuration>' is deprecated. Use 'val element = create(name)' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.smithy-format-conventions.gradle.kts:15:54 'fun <T : Any> NamedDomainObjectContainer<T>.creating(configuration: T.() -> Unit): NamedDomainObjectContainerCreatingDelegateProvider<T>' is deprecated. Use 'val element = create(name) { }' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/buildSrc/src/main/kotlin/smithy.smithy-format-conventions.gradle.kts:15:54 'fun <T> ExistingDomainObjectDelegate<out T>.getValue(receiver: Any?, property: KProperty<*>): T' is deprecated. Use the named() API instead. See the Gradle 9.6 upgrading guide.

> Task :buildSrc:compileJava NO-SOURCE
> Task :buildSrc:compileGroovy NO-SOURCE
> Task :buildSrc:classes
> Task :buildSrc:jar

> Configure project :
JReleaser Gradle Plugin 1.26.0. Consider becoming a sponsor at https://opencollective.com/jreleaser

w: file:///nix/var/nix/builds/nix-94655-3093784159/source/build.gradle.kts:98:9: 'val armored: Property<Boolean>!' is deprecated. Deprecated in Java.

> Configure project :
Smithy version: '1.75.0'
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-agent-skills/build.gradle.kts:29:35: 'fun RegisteringDomainObjectDelegateProviderWithAction<out TaskContainer, Task>.provideDelegate(receiver: Any?, property: KProperty<*>): ExistingDomainObjectDelegate<TaskProvider<Task>>' is deprecated. Use 'val task = tasks.register(name) { }' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-agent-skills/build.gradle.kts:29:35: 'fun <T : Any, C : NamedDomainObjectContainer<T>> C.registering(action: T.() -> Unit): RegisteringDomainObjectDelegateProviderWithAction<out C, T>' is deprecated. Use 'val element = register(name) { }' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-agent-skills/build.gradle.kts:29:35: 'fun <T> ExistingDomainObjectDelegate<out T>.getValue(receiver: Any?, property: KProperty<*>): T' is deprecated. Use the named() API instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-aws-endpoints/build.gradle.kts:17:46: 'fun provideDelegate(thisRef: Any?, property: KProperty<*>): ExistingDomainObjectDelegate<Configuration>' is deprecated. Use 'val element = create(name)' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-aws-endpoints/build.gradle.kts:17:46: 'val <T : Any> NamedDomainObjectContainer<T>.creating: NamedDomainObjectContainerCreatingDelegateProvider<T>' is deprecated. Use 'val element = create(name)' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-aws-endpoints/build.gradle.kts:17:46: 'fun <T> ExistingDomainObjectDelegate<out T>.getValue(receiver: Any?, property: KProperty<*>): T' is deprecated. Use the named() API instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-aws-endpoints/build.gradle.kts:48:30: 'fun <U : Task> RegisteringDomainObjectDelegateProviderWithTypeAndAction<out TaskContainer, U>.provideDelegate(receiver: Any?, property: KProperty<*>): ExistingDomainObjectDelegate<TaskProvider<U>>' is deprecated. Use 'val task = tasks.register<Type>(name) { }' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-aws-endpoints/build.gradle.kts:48:30: 'fun <T : Any, C : PolymorphicDomainObjectContainer<T>, U : T> C.registering(type: KClass<U>, action: U.() -> Unit): RegisteringDomainObjectDelegateProviderWithTypeAndAction<out C, U>' is deprecated. Use 'val element = register<Type>(name) { }' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-aws-endpoints/build.gradle.kts:48:30: 'fun <T> ExistingDomainObjectDelegate<out T>.getValue(receiver: Any?, property: KProperty<*>): T' is deprecated. Use the named() API instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-cli/build.gradle.kts:185:23: 'fun <U : Task> RegisteringDomainObjectDelegateProviderWithTypeAndAction<out TaskContainer, U>.provideDelegate(receiver: Any?, property: KProperty<*>): ExistingDomainObjectDelegate<TaskProvider<U>>' is deprecated. Use 'val task = tasks.register<Type>(name) { }' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-cli/build.gradle.kts:185:23: 'fun <T : Any, C : PolymorphicDomainObjectContainer<T>, U : T> C.registering(type: KClass<U>, action: U.() -> Unit): RegisteringDomainObjectDelegateProviderWithTypeAndAction<out C, U>' is deprecated. Use 'val element = register<Type>(name) { }' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-cli/build.gradle.kts:185:23: 'fun <T> ExistingDomainObjectDelegate<out T>.getValue(receiver: Any?, property: KProperty<*>): T' is deprecated. Use the named() API instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-cli/build.gradle.kts:249:20: 'fun provideDelegate(thisRef: Any?, property: KProperty<*>): ExistingDomainObjectDelegate<RuntimeTask>' is deprecated. Use 'val element = getByName<Type>(name)' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-cli/build.gradle.kts:249:20: 'fun <T : Any, U : T> NamedDomainObjectContainer<T>.getting(type: KClass<U>, configuration: U.() -> Unit): PolymorphicDomainObjectContainerGettingDelegateProvider<T, U>' is deprecated. Use 'val element = getByName<Type>(name) { }' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-cli/build.gradle.kts:249:20: 'fun <T> ExistingDomainObjectDelegate<out T>.getValue(receiver: Any?, property: KProperty<*>): T' is deprecated. Use the named() API instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-cli/build.gradle.kts:274:21: 'fun <U : Task> RegisteringDomainObjectDelegateProviderWithTypeAndAction<out TaskContainer, U>.provideDelegate(receiver: Any?, property: KProperty<*>): ExistingDomainObjectDelegate<TaskProvider<U>>' is deprecated. Use 'val task = tasks.register<Type>(name) { }' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-cli/build.gradle.kts:274:21: 'fun <T : Any, C : PolymorphicDomainObjectContainer<T>, U : T> C.registering(type: KClass<U>, action: U.() -> Unit): RegisteringDomainObjectDelegateProviderWithTypeAndAction<out C, U>' is deprecated. Use 'val element = register<Type>(name) { }' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-cli/build.gradle.kts:274:21: 'fun <T> ExistingDomainObjectDelegate<out T>.getValue(receiver: Any?, property: KProperty<*>): T' is deprecated. Use the named() API instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-cli/build.gradle.kts:316:36: 'fun Project.provideDelegate(any: Any?, property: KProperty<*>): PropertyDelegate' is deprecated. Use 'val property = project.property(name)' or 'val property = project.findProperty(name)' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-cli/build.gradle.kts:317:41: 'fun Project.provideDelegate(any: Any?, property: KProperty<*>): PropertyDelegate' is deprecated. Use 'val property = project.property(name)' or 'val property = project.findProperty(name)' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-cli/build.gradle.kts:332:27: 'fun <U : Task> RegisteringDomainObjectDelegateProviderWithTypeAndAction<out TaskContainer, U>.provideDelegate(receiver: Any?, property: KProperty<*>): ExistingDomainObjectDelegate<TaskProvider<U>>' is deprecated. Use 'val task = tasks.register<Type>(name) { }' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-cli/build.gradle.kts:332:27: 'fun <T : Any, C : PolymorphicDomainObjectContainer<T>, U : T> C.registering(type: KClass<U>, action: U.() -> Unit): RegisteringDomainObjectDelegateProviderWithTypeAndAction<out C, U>' is deprecated. Use 'val element = register<Type>(name) { }' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-cli/build.gradle.kts:332:27: 'fun <T> ExistingDomainObjectDelegate<out T>.getValue(receiver: Any?, property: KProperty<*>): T' is deprecated. Use the named() API instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-cli/build.gradle.kts:341:23: 'fun <U : Task> RegisteringDomainObjectDelegateProviderWithTypeAndAction<out TaskContainer, U>.provideDelegate(receiver: Any?, property: KProperty<*>): ExistingDomainObjectDelegate<TaskProvider<U>>' is deprecated. Use 'val task = tasks.register<Type>(name) { }' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-cli/build.gradle.kts:341:23: 'fun <T : Any, C : PolymorphicDomainObjectContainer<T>, U : T> C.registering(type: KClass<U>, action: U.() -> Unit): RegisteringDomainObjectDelegateProviderWithTypeAndAction<out C, U>' is deprecated. Use 'val element = register<Type>(name) { }' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-cli/build.gradle.kts:341:23: 'fun <T> ExistingDomainObjectDelegate<out T>.getValue(receiver: Any?, property: KProperty<*>): T' is deprecated. Use the named() API instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-cli/build.gradle.kts:348:19: 'fun RegisteringDomainObjectDelegateProviderWithAction<out TaskContainer, Task>.provideDelegate(receiver: Any?, property: KProperty<*>): ExistingDomainObjectDelegate<TaskProvider<Task>>' is deprecated. Use 'val task = tasks.register(name) { }' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-cli/build.gradle.kts:348:19: 'fun <T : Any, C : NamedDomainObjectContainer<T>> C.registering(action: T.() -> Unit): RegisteringDomainObjectDelegateProviderWithAction<out C, T>' is deprecated. Use 'val element = register(name) { }' instead. See the Gradle 9.6 upgrading guide.
w: file:///nix/var/nix/builds/nix-94655-3093784159/source/smithy-cli/build.gradle.kts:348:19: 'fun <T> ExistingDomainObjectDelegate<out T>.getValue(receiver: Any?, property: KProperty<*>): T' is deprecated. Use the named() API instead. See the Gradle 9.6 upgrading guide.

> Task :smithy-syntax:processResources NO-SOURCE
> Task :smithy-jmespath:processResources NO-SOURCE
> Task :smithy-cli:generateVersionFile
> Task :smithy-diff:processResources
> Task :smithy-build:processResources
> Task :smithy-cli:processResources NO-SOURCE
> Task :smithy-model:processResources

> Task :smithy-utils:compileJava
warning: [options] source value 8 is obsolete and will be removed in a future release
warning: [options] target value 8 is obsolete and will be removed in a future release
warning: [options] To suppress warnings about obsolete options, use -Xlint:-options.
3 warnings

> Task :smithy-utils:processResources NO-SOURCE
> Task :smithy-utils:classes
> Task :smithy-utils:jar

> Task :smithy-jmespath:compileJava
warning: [options] source value 8 is obsolete and will be removed in a future release
warning: [options] target value 8 is obsolete and will be removed in a future release
warning: [options] To suppress warnings about obsolete options, use -Xlint:-options.
3 warnings

> Task :smithy-jmespath:classes
> Task :smithy-jmespath:jar

> Task :smithy-model:compileJava
warning: [options] source value 8 is obsolete and will be removed in a future release
warning: [options] target value 8 is obsolete and will be removed in a future release
warning: [options] To suppress warnings about obsolete options, use -Xlint:-options.
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
3 warnings

> Task :smithy-model:classes
> Task :smithy-model:jar

> Task :smithy-diff:compileJava
warning: [options] source value 8 is obsolete and will be removed in a future release
warning: [options] target value 8 is obsolete and will be removed in a future release
warning: [options] To suppress warnings about obsolete options, use -Xlint:-options.
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: /nix/var/nix/builds/nix-94655-3093784159/source/smithy-diff/src/main/java/software/amazon/smithy/diff/testrunner/SmithyDiffTestSuite.java uses unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.
3 warnings

> Task :smithy-diff:classes
> Task :smithy-diff:jar

> Task :smithy-syntax:compileJava
warning: [options] source value 8 is obsolete and will be removed in a future release
warning: [options] target value 8 is obsolete and will be removed in a future release
warning: [options] To suppress warnings about obsolete options, use -Xlint:-options.
3 warnings

> Task :smithy-syntax:classes

> Task :smithy-build:compileJava
warning: [options] source value 8 is obsolete and will be removed in a future release
warning: [options] target value 8 is obsolete and will be removed in a future release
warning: [options] To suppress warnings about obsolete options, use -Xlint:-options.
Note: /nix/var/nix/builds/nix-94655-3093784159/source/smithy-build/src/main/java/software/amazon/smithy/build/plugins/NullabilityReportPlugin.java uses or overrides a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
3 warnings

> Task :smithy-build:classes
> Task :smithy-build:jar
> Task :smithy-syntax:shadowJar

> Task :smithy-cli:compileJava
warning: [options] source value 8 is obsolete and will be removed in a future release
warning: [options] target value 8 is obsolete and will be removed in a future release
warning: [options] To suppress warnings about obsolete options, use -Xlint:-options.
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
3 warnings

> Task :smithy-cli:classes

> Task :smithy-cli:shadowJar
'META-INF/sisu/javax.inject.Named' is matched by com.github.jengelman.gradle.plugins.shadow.transformers.ServiceFileTransformer but its DuplicatesStrategy is EXCLUDE — duplicates may be silently dropped before the transformer processes them.
Set it to INCLUDE or WARN to ensure all duplicates are processed by the transformer.
See https://gradleup.com/shadow/configuration/merging/#handling-duplicates-strategy for more details.
'META-INF/services/org.slf4j.spi.SLF4JServiceProvider' is matched by com.github.jengelman.gradle.plugins.shadow.transformers.ServiceFileTransformer but its DuplicatesStrategy is EXCLUDE — duplicates may be silently dropped before the transformer processes them.
Set it to INCLUDE or WARN to ensure all duplicates are processed by the transformer.
See https://gradleup.com/shadow/configuration/merging/#handling-duplicates-strategy for more details.
'META-INF/services/org.apache.commons.logging.LogFactory' is matched by com.github.jengelman.gradle.plugins.shadow.transformers.ServiceFileTransformer but its DuplicatesStrategy is EXCLUDE — duplicates may be silently dropped before the transformer processes them.
Set it to INCLUDE or WARN to ensure all duplicates are processed by the transformer.
See https://gradleup.com/shadow/configuration/merging/#handling-duplicates-strategy for more details.

[Incubating] Problems report is available at: file:///nix/var/nix/builds/nix-94655-3093784159/source/build/reports/problems/problems-report.html

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.9.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD SUCCESSFUL in 55s
28 actionable tasks: 28 executed
buildPhase completed in 56 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/9.9.1/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
Daemon will be stopped at the end of the build 
> Task :buildSrc:checkKotlinCompilerVersion
> Task :buildSrc:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :buildSrc:generateExternalPluginSpecBuilders UP-TO-DATE
> Task :buildSrc:extractPrecompiledScriptPluginPlugins UP-TO-DATE
> Task :buildSrc:compilePluginsBlocks UP-TO-DATE
> Task :buildSrc:generatePrecompiledScriptPluginAccessors UP-TO-DATE
> Task :buildSrc:generateScriptPluginAdapters UP-TO-DATE
> Task :buildSrc:compileKotlin UP-TO-DATE
> Task :buildSrc:compileJava NO-SOURCE
> Task :buildSrc:compileGroovy NO-SOURCE
> Task :buildSrc:pluginDescriptors UP-TO-DATE
> Task :buildSrc:processResources UP-TO-DATE
> Task :buildSrc:classes UP-TO-DATE
> Task :buildSrc:jar UP-TO-DATE

> Configure project :
JReleaser Gradle Plugin 1.26.0. Consider becoming a sponsor at https://opencollective.com/jreleaser
Smithy version: '1.75.0'

> Task :smithy-jmespath:processResources NO-SOURCE
> Task :smithy-syntax:processResources NO-SOURCE
> Task :smithy-cli:generateVersionFile UP-TO-DATE
> Task :smithy-cli:processResources NO-SOURCE
> Task :smithy-diff:processResources UP-TO-DATE
> Task :smithy-build:processResources UP-TO-DATE
> Task :smithy-model:processResources UP-TO-DATE
> Task :smithy-utils:compileJava UP-TO-DATE
> Task :smithy-utils:processResources NO-SOURCE
> Task :smithy-utils:classes UP-TO-DATE
> Task :smithy-utils:jar UP-TO-DATE
> Task :smithy-jmespath:compileJava UP-TO-DATE
> Task :smithy-jmespath:classes UP-TO-DATE
> Task :smithy-jmespath:jar UP-TO-DATE
> Task :smithy-model:compileJava UP-TO-DATE
> Task :smithy-cli:processTestResources
> Task :smithy-model:classes UP-TO-DATE
> Task :smithy-model:jar UP-TO-DATE
> Task :smithy-diff:compileJava UP-TO-DATE
> Task :smithy-diff:classes UP-TO-DATE
> Task :smithy-syntax:compileJava UP-TO-DATE
> Task :smithy-diff:jar UP-TO-DATE
> Task :smithy-syntax:classes UP-TO-DATE
> Task :smithy-build:compileJava UP-TO-DATE
> Task :smithy-build:classes UP-TO-DATE
> Task :smithy-build:jar UP-TO-DATE
> Task :smithy-syntax:shadowJar UP-TO-DATE
> Task :smithy-cli:compileJava UP-TO-DATE
> Task :smithy-cli:classes UP-TO-DATE

> Task :smithy-cli:compileTestJava
Note: /nix/var/nix/builds/nix-94655-3093784159/source/smithy-cli/src/test/java/software/amazon/smithy/cli/dependencies/FileCacheResolverTest.java uses or overrides a deprecated API.
Note: Recompile with -Xlint:deprecation for details.

> Task :smithy-cli:testClasses
> Task :smithy-cli:test
> Task :smithy-cli:jacocoTestReport

[Incubating] Problems report is available at: file:///nix/var/nix/builds/nix-94655-3093784159/source/build/reports/problems/problems-report.html

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.9.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD SUCCESSFUL in 14s
31 actionable tasks: 5 executed, 26 up-to-date
Consider enabling configuration cache to speed up this build: https://docs.gradle.org/9.9.1/userguide/configuration_cache_enabling.html
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /nix/var/nix/builds/nix-94655-3093784159/ in /nix/store/51jd1ai7f41fdinsnc81n06vhvh91s63-smithy-cli-1.75.0...
patching script interpreter paths in /nix/store/51jd1ai7f41fdinsnc81n06vhvh91s63-smithy-cli-1.75.0
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Successfully managed to find version 1.75.0 in the output of the command /nix/store/51jd1ai7f41fdinsnc81n06vhvh91s63-smithy-cli-1.75.0/bin/smithy --version
1.75.0
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
```
