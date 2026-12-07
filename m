From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] josm: build from source instead of .jar files
Date: Mon, 07 Dec 2026 22:35:16 +0000
Message-ID: <596297.r6230829660@nixpkgs.nixlore.dev>
In-Reply-To: <596297@nixpkgs.nixlore.dev>
References: <596297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596297#pullrequestreview-6230829660
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It fails to build on Mac
```
josm-19700-deps> building '/nix/store/zb4kyz671zdp9gs1q4qcma0kc4naj470-josm-19700-deps.drv'                                                                                                                                                                                            23:34 [115/19096]
josm-19700-deps> Running phase: unpackPhase
josm-19700-deps> unpacking source archive /nix/store/0lcl1kh978nn49w21pnh7d4bksn2n2l3-svn-r19700
josm-19700-deps> source root is svn-r19700
josm-19700-deps> Running phase: patchPhase
josm-19700-deps> Running phase: updateAutotoolsGnuConfigScriptsPhase
josm-19700-deps> Running phase: configurePhase
josm-19700-deps> no configure script, doing nothing
josm-19700-deps> Running phase: buildPhase
josm-19700-deps> Buildfile: /nix/var/nix/builds/nix-75852-4072291142/svn-r19700/build.xml
josm-19700-deps>
josm-19700-deps> init-javaversions:
josm-19700-deps>
josm-19700-deps> init-ivy:
josm-19700-deps>       [get] Getting: https://josm.openstreetmap.de/repository/public/org/apache/ivy/ivy/2.5.3/ivy-2.5.3.jar
josm-19700-deps>       [get] To: /nix/var/nix/builds/nix-75852-4072291142/svn-r19700/tools/ivy/ivy-2.5.3.jar
josm-19700-deps>
josm-19700-deps> resolve:
josm-19700-deps> [ivy:resolve] :: Apache Ivy 2.5.3 - 20241223125031 :: https://ant.apache.org/ivy/ ::
josm-19700-deps> [ivy:resolve] :: loading settings :: file = /nix/var/nix/builds/nix-75852-4072291142/svn-r19700/ivysettings.xml
josm-19700-deps>
josm-19700-deps> BUILD FAILED
josm-19700-deps> /nix/var/nix/builds/nix-75852-4072291142/svn-r19700/build.xml:1073: impossible to resolve dependencies:
josm-19700-deps>        java.io.FileNotFoundException: /var/empty/.ivy2/cache/resolved-org.openstreetmap-josm-working@darwin01.xml (No such file or directory)
josm-19700-deps>        at java.base/java.io.FileOutputStream.open0(Native Method)
josm-19700-deps>        at java.base/java.io.FileOutputStream.open(FileOutputStream.java:289)
josm-19700-deps>        at java.base/java.io.FileOutputStream.<init>(FileOutputStream.java:230)
josm-19700-deps>        at java.base/java.io.FileOutputStream.<init>(FileOutputStream.java:179)
josm-19700-deps>        at org.apache.ivy.plugins.parser.xml.XmlModuleDescriptorUpdater.update(XmlModuleDescriptorUpdater.java:142)
josm-19700-deps>        at org.apache.ivy.plugins.parser.xml.XmlModuleDescriptorParser.toIvyFile(XmlModuleDescriptorParser.java:169)
josm-19700-deps>        at org.apache.ivy.core.module.descriptor.DefaultModuleDescriptor.toIvyFile(DefaultModuleDescriptor.java:551)
josm-19700-deps>        at org.apache.ivy.core.cache.DefaultResolutionCacheManager.saveResolvedModuleDescriptor(DefaultResolutionCacheManager.java:184)
josm-19700-deps>        at org.apache.ivy.core.resolve.ResolveEngine.resolve(ResolveEngine.java:259)
josm-19700-deps>        at org.apache.ivy.core.resolve.ResolveEngine.resolve(ResolveEngine.java:206)
josm-19700-deps>        at org.apache.ivy.Ivy.resolve(Ivy.java:507)
josm-19700-deps>        at org.apache.ivy.ant.IvyResolve.doExecute(IvyResolve.java:328)
josm-19700-deps>        at org.apache.ivy.ant.IvyTask.execute(IvyTask.java:259)
josm-19700-deps>        at org.apache.tools.ant.UnknownElement.execute(UnknownElement.java:299)
josm-19700-deps>        at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
josm-19700-deps>        at java.base/java.lang.reflect.Method.invoke(Method.java:580)
josm-19700-deps>        at org.apache.tools.ant.dispatch.DispatchUtils.execute(DispatchUtils.java:99)
josm-19700-deps>        at org.apache.tools.ant.Task.perform(Task.java:350)
josm-19700-deps>        at org.apache.tools.ant.Target.execute(Target.java:449)
josm-19700-deps>        at org.apache.tools.ant.Target.performTasks(Target.java:470)
josm-19700-deps>        at org.apache.tools.ant.Project.executeSortedTargets(Project.java:1406)
josm-19700-deps>        at org.apache.tools.ant.Project.executeTarget(Project.java:1379)
josm-19700-deps>        at org.apache.tools.ant.helper.DefaultExecutor.executeTargets(DefaultExecutor.java:41)
josm-19700-deps>        at org.apache.tools.ant.Project.executeTargets(Project.java:1269)
josm-19700-deps>        at org.apache.tools.ant.Main.runBuild(Main.java:818)
josm-19700-deps>        at org.apache.tools.ant.Main.startAnt(Main.java:223)
josm-19700-deps>        at org.apache.tools.ant.launch.Launcher.run(Launcher.java:284)
josm-19700-deps>        at org.apache.tools.ant.launch.Launcher.main(Launcher.java:101)
josm-19700-deps>
josm-19700-deps> Total time: 2 seconds
```
