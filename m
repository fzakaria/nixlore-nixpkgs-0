From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 30 May 2026 21:29:35 +0000
Message-ID: <461881.c4584904876@nixpkgs.nixlore.dev>
In-Reply-To: <461881@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#issuecomment-4584904876
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the linking issue. The launcher runs fine, but attempting to actually run the game results in graphics drivers not being found. `-set LD_LIBRARY_PATH ${addDriverRunpath.driverLink}` _should_ be handling that.
```
[22:25:43] [Render thread/INFO]: Backend library: LWJGL version 3.4.1+2
[22:25:43] [Render thread/ERROR]: Failed to create backend OpenGL
com.mojang.blaze3d.systems.BackendCreationException: Driver does not support OpenGL
	at com.mojang.blaze3d.opengl.GlBackend.handleWindowCreationErrors(GlBackend.java:35)
	at com.mojang.blaze3d.platform.Window.createGlfwWindow(Window.java:140)
	at com.mojang.blaze3d.platform.Window.createWindow(Window.java:152)
	at com.mojang.blaze3d.platform.Window.<init>(Window.java:105)
	at net.minecraft.client.Minecraft.<init>(Minecraft.java:512)
	at net.minecraft.client.main.Main.main(Main.java:232)
	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:104)
	at java.base/java.lang.reflect.Method.invoke(Method.java:565)
	at org.polymc.impl.OneSixLauncher.invokeMain(OneSixLauncher.java:104)
	at org.polymc.impl.OneSixLauncher.launchWithMainClass(OneSixLauncher.java:176)
	at org.polymc.impl.OneSixLauncher.launch(OneSixLauncher.java:186)
	at org.polymc.EntryPoint.listen(EntryPoint.java:144)
	at org.polymc.EntryPoint.main(EntryPoint.java:74)
missing software! (we will try basic console input)
 ___________
/           \ 
| tiny file |
|  dialogs  |
\_____  ____/
      \|
tiny file dialogs on UNIX needs:
   applescript or kdialog or yad or Xdialog
or zenity (or matedialog or shellementary or qarma)
or python (2 or 3) + tkinter + python-dbus (optional)
or dialog (opens console if needed) ** Disabled by default **
or xterm + bash (opens console for basic input)
or existing console for basic input.
Minecraft
No supported graphics backend was found.
- Tried OpenGL: 
  Driver does not support OpenGL
press enter to continue 
[22:25:43] [Render thread/WARN]: Failed to create window: 
com.mojang.blaze3d.platform.Window$WindowInitFailed: No supported graphics backend was found.
- Tried OpenGL: 
  Driver does not support OpenGL
	at net.minecraft.client.Minecraft.<init>(Minecraft.java:531)
	at net.minecraft.client.main.Main.main(Main.java:232)
	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:104)
	at java.base/java.lang.reflect.Method.invoke(Method.java:565)
	at org.polymc.impl.OneSixLauncher.invokeMain(OneSixLauncher.java:104)
	at org.polymc.impl.OneSixLauncher.launchWithMainClass(OneSixLauncher.java:176)
	at org.polymc.impl.OneSixLauncher.launch(OneSixLauncher.java:186)
	at org.polymc.EntryPoint.listen(EntryPoint.java:144)
	at org.polymc.EntryPoint.main(EntryPoint.java:74)
Process exited with code 0.
```
Same on both Intel & AMD.

Was it working before and something has broken, or was launching the game never tested?
