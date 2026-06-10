From: "ChemicalCarnivore" <ChemicalCarnivore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Wed, 10 Jun 2026 20:54:44 +0000
Message-ID: <461881.c4674411003@nixpkgs.nixlore.dev>
In-Reply-To: <461881@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#issuecomment-4674411003
X-GitHub-Login: ChemicalCarnivore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it to build with the patch, thanks for the work!

Vanilla and stable mc launches, but [gregtech modpack beta 2.9]( https://downloads.gtnewhorizons.com/Multi_mc_downloads/betas/GT_New_Horizons_2.9.0-beta-1_Java_17-25.zip) (link to multimc zip) gives me:
```
[21:11:30] [Client thread/INFO]: LWJGL Version: 3.4.2-snapshot+9
[21:11:30] [Client thread/ERROR] [Angelica]: FATAL: Failed to create OpenGL core profile context.
[21:11:30] [Client thread/ERROR] [Angelica]: Error: Could not create the Display window: Could not create GLES window surface
[21:11:30] [Client thread/ERROR] [Angelica]: GPU info: not available (no GL context)
[21:11:30] [Client thread/WARN] [FML]: =============================================================
[21:11:30] [Client thread/WARN] [FML]: MOD HAS DIRECT REFERENCE System.exit() THIS IS NOT ALLOWED REROUTING TO FML!
[21:11:30] [Client thread/WARN] [FML]: Offendor: org/polymc/EntryPoint.main([Ljava/lang/String;)V
[21:11:30] [Client thread/WARN] [FML]: Use FMLCommonHandler.exitJava instead
[21:11:30] [Client thread/WARN] [FML]: =============================================================
[21:11:30] [Client thread/ERROR]: Couldn't set pixel format
org.lwjglx.LWJGLException: Failed to create OpenGL core profile context
	at Launch//net.minecraftforge.client.ForgeHooksClient.createDisplay(ForgeHooksClient.java:650) ~[ForgeHooksClient.class:?]
	at Launch//net.minecraft.client.Minecraft.func_71384_a(Minecraft.java:432) [bao.class:?]
	at Launch//net.minecraft.client.Minecraft.func_99999_d(Minecraft.java:9599) [bao.class:?]
	at Launch//net.minecraft.client.main.Main.main(SourceFile:148) [Main.class:?]
	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:104) ~[?:?]
	at java.base/java.lang.reflect.Method.invoke(Method.java:565) ~[?:?]
	at System//net.minecraft.launchwrapper.Launch.rfb$realLaunch(Launch.java:250) [Launch.class:?]
	at System//net.minecraft.launchwrapper.Launch.launch(Launch.java:35) [Launch.class:?]
	at System//net.minecraft.launchwrapper.Launch.main(Launch.java:60) [Launch.class:?]
	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:104) ~[?:?]
	at java.base/java.lang.reflect.Method.invoke(Method.java:565) ~[?:?]
	at com.gtnewhorizons.retrofuturabootstrap.Main.main(Main.java:207) [lwjgl3ify-3.0.23-forgePatches.jar:3.0.23]
	at com.gtnewhorizons.retrofuturabootstrap.MainStartOnFirstThread.lambda$main$1(MainStartOnFirstThread.java:47) [lwjgl3ify-3.0.23-forgePatches.jar:3.0.23]
	at java.base/java.lang.Thread.run(Thread.java:1474) [?:?]
Caused by: java.lang.RuntimeException: Could not create the Display window: Could not create GLES window surface
	at Launch//org.lwjglx.opengl.Display.lambda$create$0(Display.java:223) ~[lwjgl3ify-3.0.23.jar:3.0.23]
	at java.base/java.util.concurrent.Executors$RunnableAdapter.call(Executors.java:545) ~[?:?]
	at Launch//me.eigenraven.lwjgl3ify.client.MainThreadExec$CallableWithClassLoader.call(MainThreadExec.java:51) ~[MainThreadExec$CallableWithClassLoader.class:3.0.23]
	at java.base/java.util.concurrent.FutureTask.run(FutureTask.java:328) ~[?:?]
	at com.gtnewhorizons.retrofuturabootstrap.MainStartOnFirstThread.eventLoop(MainStartOnFirstThread.java:81) ~[lwjgl3ify-3.0.23-forgePatches.jar:3.0.23]
	at com.gtnewhorizons.retrofuturabootstrap.MainStartOnFirstThread.main(MainStartOnFirstThread.java:59) ~[lwjgl3ify-3.0.23-forgePatches.jar:3.0.23]
	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:104) ~[?:?]
	at java.base/java.lang.reflect.Method.invoke(Method.java:565) ~[?:?]
	at System//org.polymc.impl.OneSixLauncher.invokeMain(OneSixLauncher.java:104) ~[OneSixLauncher.class:?]
	at System//org.polymc.impl.OneSixLauncher.launchWithMainClass(OneSixLauncher.java:176) ~[OneSixLauncher.class:?]
	at System//org.polymc.impl.OneSixLauncher.launch(OneSixLauncher.java:186) ~[OneSixLauncher.class:?]
	at System//org.polymc.EntryPoint.listen(EntryPoint.java:144) ~[EntryPoint.class:?]
	at System//org.polymc.EntryPoint.main(EntryPoint.java:74) ~[EntryPoint.class:?]
[21:11:31] [Client thread/INFO] [BackendManager]: Found backend: OpenGL (LWJGL2) (priority 0)
[21:11:31] [Client thread/INFO] [BackendManager]: Found backend: OpenGL (LWJGL3) (priority 50)
[21:11:31] [Client thread/INFO] [BackendManager]: Selected backend: OpenGL (LWJGL3) (priority 50)
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x00007116d002134c, pid=13009, tid=13031
#
# JRE version: OpenJDK Runtime Environment (nix) (25.0.4+1) (build 25.0.4+1)
# Java VM: OpenJDK 64-Bit Server VM (nix) (25.0.4+1, mixed mode, sharing, tiered, compressed oops, compressed class ptrs, g1 gc, linux-amd64)
# Problematic frame:
# C  [liblwjgl_opengl.so+0xa34c]  Java_org_lwjgl_opengl_GL11C_nglGetIntegerv__IJ+0xc
#
# Core dump will be written. Default location: Determined by the following: "/nix/store/6wwlddz50m13q4w6w24rb7qk96c0q6j5-systemd/lib/systemd/systemd-coredump %P %u %g %s %t %c %h %d %F" (alternatively, falling back to /home/a/.local/share/PolyMC/instances/GT_New_Horizons_2.9.0-beta-1_Java_17-25/.minecraft/core.13009)
#
# An error report file with more information is saved as:
# /home/a/.local/share/PolyMC/instances/GT_New_Horizons_2.9.0-beta-1_Java_17-25/.minecraft/hs_err_pid13009.log
[10.991s][warning][os ] Loading hsdis library failed
#
# If you would like to submit a bug report, please visit:
#   https://bugreport.java.com/bugreport/crash.jsp
# The crash happened outside the Java Virtual Machine in native code.
# See problematic frame for where to report the bug.
#
Process crashed with exitcode 6.
```

I'm not sure if it's just the modpack (it is a beta!) but given the similarity to the above, that I can't see anything with a cursory search of upstream issues, and prior occurrences of this kind of thing turning out to be nix related I thought I'd drop this here in case it recognizably is an issue with this package.
