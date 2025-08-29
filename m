From: "nemonical" <nemonical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/freenet: unable to load WebOfTrust plugin
Date: Fri, 29 Aug 2025 09:58:53 +0000
Message-ID: <438204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438204
X-GitHub-Login: nemonical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The Freenet NixOS module is unable to load the WebOfTrust plugin, an integral part of the Freenet ecosystem.
I have tested this on non-NixOS systems and the problem is unique to NixOS:

The error message is this:
```
The plugin WebOfTrust could not be loaded: class java.lang.reflect.InaccessibleObjectException: Unable to make field private final java.lang.String java.lang.Enum.name accessible: module java.base does not "opens java.lang" to unnamed module @365185bd
       at java.base/java.lang.reflect.AccessibleObject.throwInaccessibleObjectException(AccessibleObject.java:391)
       at java.base/java.lang.reflect.AccessibleObject.checkCanSetAccessible(AccessibleObject.java:367)
       at java.base/java.lang.reflect.AccessibleObject.checkCanSetAccessible(AccessibleObject.java:315)
       at java.base/java.lang.reflect.Field.checkCanSetAccessible(Field.java:183)
       at java.base/java.lang.reflect.Field.setAccessible(Field.java:177)
       at com.db4o.internal.JDK_1_2.setAccessible(JDK_1_2.java:150)
       at com.db4o.internal.Platform4.setAccessible(Platform4.java:615)
       at com.db4o.reflect.jdk.JdkField.setAccessible(JdkField.java:65)
       at com.db4o.reflect.jdk.JdkField.<init>(JdkField.java:41)
       at com.db4o.reflect.jdk.JdkClass.createField(JdkClass.java:85)
       at com.db4o.reflect.jdk.JdkClass.getDeclaredFields(JdkClass.java:93)
       at com.db4o.reflect.generic.GenericClass.getDeclaredFields(GenericClass.java:130)
       at com.db4o.internal.ClassMetadata.reflectFields(ClassMetadata.java:1739)
       at com.db4o.internal.ClassMetadata.collectReflectFields(ClassMetadata.java:296)
       at com.db4o.internal.ClassMetadata.addMembers(ClassMetadata.java:200)
       at com.db4o.internal.ClassMetadata.checkChanges(ClassMetadata.java:376)
       at com.db4o.internal.ClassMetadataRepository.readClassMetadata(ClassMetadataRepository.java:459)
       at com.db4o.internal.ClassMetadataRepository.getClassMetadata(ClassMetadataRepository.java:260)
       at com.db4o.internal.PartialObjectContainer.classMetadataForId(PartialObjectContainer.java:1019)
       at com.db4o.internal.marshall.ClassMarshaller.read(ClassMarshaller.java:93)
       at com.db4o.internal.ClassMetadata.forceRead(ClassMetadata.java:1474)
       at com.db4o.internal.ClassMetadata.readThis(ClassMetadata.java:1461)
       at com.db4o.internal.ClassMetadataRepository.readClassMetadata(ClassMetadataRepository.java:458)
       at com.db4o.internal.ClassMetadataRepository.getClassMetadata(ClassMetadataRepository.java:260)
       at com.db4o.internal.PartialObjectContainer.classMetadataForId(PartialObjectContainer.java:1019)
       at com.db4o.internal.PartialObjectContainer.fieldHandlerForId(PartialObjectContainer.java:1194)
       at com.db4o.internal.FieldMetadata.loadHandlerById(FieldMetadata.java:777)
       at com.db4o.internal.marshall.FieldMarshaller0.fromSpec(FieldMarshaller0.java:83)
       at com.db4o.internal.marshall.FieldMarshaller1.fromSpec(FieldMarshaller1.java:61)
       at com.db4o.internal.marshall.FieldMarshaller0.read(FieldMarshaller0.java:65)
       at com.db4o.internal.marshall.ClassMarshaller.readFields(ClassMarshaller.java:123)
       at com.db4o.internal.marshall.ClassMarshaller.read(ClassMarshaller.java:107)
       at com.db4o.internal.ClassMetadata.forceRead(ClassMetadata.java:1474)
       at com.db4o.internal.ClassMetadata.readThis(ClassMetadata.java:1461)
       at com.db4o.internal.ClassMetadataRepository.readClassMetadata(ClassMetadataRepository.java:458)
       at com.db4o.internal.ClassMetadataRepository.classMetadataForReflectClass(ClassMetadataRepository.java:201)
       at com.db4o.internal.ClassMetadataRepository.produceClassMetadata(ClassMetadataRepository.java:206)
       at com.db4o.internal.PartialObjectContainer.produceClassMetadata(PartialObjectContainer.java:970)
       at com.db4o.internal.query.processor.QConClass.<init>(QConClass.java:49)
       at com.db4o.internal.query.processor.QConClass.<init>(QConClass.java:58)
       at com.db4o.internal.query.processor.QQueryBase.addClassConstraint(QQueryBase.java:190)
       at com.db4o.internal.query.processor.QQueryBase.constrain(QQueryBase.java:129)
       at plugins.WebOfTrust.WebOfTrust.getAllIdentities(WebOfTrust.java:2414)
       at plugins.WebOfTrust.IdentityFetcher.start(IdentityFetcher.java:741)
       at plugins.WebOfTrust.WebOfTrust.runPlugin(WebOfTrust.java:297)
       at freenet.pluginmanager.PluginHandler.startPlugin(PluginHandler.java:44)
       at freenet.pluginmanager.PluginManager.realStartPlugin(PluginManager.java:383)
       at freenet.pluginmanager.PluginManager.startPluginOfficial(PluginManager.java:343)
       at freenet.pluginmanager.PluginManager.startPluginAuto(PluginManager.java:307)
       at freenet.pluginmanager.PluginManager$3.run(PluginManager.java:205)
       at freenet.support.PooledExecutor$MyThread.innerRun(PooledExecutor.java:259)
       at freenet.support.PooledExecutor$MyThread.realRun(PooledExecutor.java:197)
       at freenet.support.io.NativeThread.run(NativeThread.java:156)

You can try again.
```
### Steps to reproduce

- enable the freenet module and rebuild system
- on the plugins page of the web interface load the WebOfTrustPlugin
- wait for it to download
- error message

### Expected behaviour

The plugin should load without error and the WebOfTrust functionality should become available

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.42, NixOS, 25.11 (Xantusia), 25.11.20250827.8a6d542`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/r6g8ksyz42q28va8qjd021fwlxs010xw-source`

### Notify maintainers

@nagy

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/438204
