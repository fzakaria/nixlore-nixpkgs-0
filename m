From: "Supermarcel10" <Supermarcel10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdfsam-basic: UncaughtExceptionLogger when Starting Application
Date: Wed, 22 Oct 2025 21:32:10 +0000
Message-ID: <453783.c3434273355@nixpkgs.nixlore.dev>
In-Reply-To: <453783@nixpkgs.nixlore.dev>
References: <453783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453783#issuecomment-3434273355
X-GitHub-Login: Supermarcel10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

Yes, I can still replicate the issue.
I've ran the exact same command as you, but my output is different:
```
[marcel@marcel-pc:~]$ nix run github:NixOS/nixpkgs/nixos-25.05#pdfsam-basic 
INFO 22:26:28.815 org.pdfsam.gui.PdfsamApp.init [JavaFX-Launcher] Starting...
INFO 22:26:29.381 org.sejda.core.context.DefaultSejdaConfiguration.<init> [JavaFX Application Thread] Configuring Sejda 5.1.10
Exception in Application start method
INFO 22:26:29.403 org.pdfsam.gui.PdfsamApp.stop [JavaFX Application Thread] Closing PDFsam...
ERROR 22:26:29.427 org.pdfsam.gui.UncaughtExceptionLogger.uncaughtException [main] Unexpected error: java.lang.RuntimeException: Exception in Application start method
	at javafx.graphics/com.sun.javafx.application.LauncherImpl.launchApplication1(LauncherImpl.java:893)
	at javafx.graphics/com.sun.javafx.application.LauncherImpl.lambda$launchApplication$2(LauncherImpl.java:196)
	at java.base/java.lang.Thread.run(Thread.java:1583)
Caused by: java.lang.NoSuchMethodError: 'javafx.application.Platform$Preferences javafx.application.Platform.getPreferences()'
	at org.pdfsam.gui@5.3.1/org.pdfsam.gui.theme.Themes.defaultTheme(Themes.java:66)
	at java.base/java.util.Optional.orElseGet(Optional.java:364)
	at org.pdfsam.gui@5.3.1/org.pdfsam.gui.theme.Themes.getOrDefault(Themes.java:50)
	at org.pdfsam.gui@5.3.1/org.pdfsam.gui.PdfsamApp.initTheme(PdfsamApp.java:184)
	at org.pdfsam.gui@5.3.1/org.pdfsam.gui.PdfsamApp.initScene(PdfsamApp.java:173)
	at org.pdfsam.gui@5.3.1/org.pdfsam.gui.PdfsamApp.start(PdfsamApp.java:116)
	at javafx.graphics/com.sun.javafx.application.LauncherImpl.lambda$launchApplication1$9(LauncherImpl.java:839)
	at javafx.graphics/com.sun.javafx.application.PlatformImpl.lambda$runAndWait$12(PlatformImpl.java:483)
	at javafx.graphics/com.sun.javafx.application.PlatformImpl.lambda$runLater$10(PlatformImpl.java:456)
	at java.base/java.security.AccessController.doPrivileged(AccessController.java:400)
	at javafx.graphics/com.sun.javafx.application.PlatformImpl.lambda$runLater$11(PlatformImpl.java:455)
	at javafx.graphics/com.sun.glass.ui.InvokeLaterDispatcher$Future.run(InvokeLaterDispatcher.java:95)
	at javafx.graphics/com.sun.glass.ui.gtk.GtkApplication._runLoop(Native Method)
	at javafx.graphics/com.sun.glass.ui.gtk.GtkApplication.lambda$runLoop$10(GtkApplication.java:263)
	... 1 morejava.lang.RuntimeException: Exception in Application start method
	at javafx.graphics/com.sun.javafx.application.LauncherImpl.launchApplication1(LauncherImpl.java:893)
	at javafx.graphics/com.sun.javafx.application.LauncherImpl.lambda$launchApplication$2(LauncherImpl.java:196)
	at java.base/java.lang.Thread.run(Thread.java:1583)
Caused by: java.lang.NoSuchMethodError: 'javafx.application.Platform$Preferences javafx.application.Platform.getPreferences()'
	at org.pdfsam.gui@5.3.1/org.pdfsam.gui.theme.Themes.defaultTheme(Themes.java:66)
	at java.base/java.util.Optional.orElseGet(Optional.java:364)
	at org.pdfsam.gui@5.3.1/org.pdfsam.gui.theme.Themes.getOrDefault(Themes.java:50)
	at org.pdfsam.gui@5.3.1/org.pdfsam.gui.PdfsamApp.initTheme(PdfsamApp.java:184)
	at org.pdfsam.gui@5.3.1/org.pdfsam.gui.PdfsamApp.initScene(PdfsamApp.java:173)
	at org.pdfsam.gui@5.3.1/org.pdfsam.gui.PdfsamApp.start(PdfsamApp.java:116)
	at javafx.graphics/com.sun.javafx.application.LauncherImpl.lambda$launchApplication1$9(LauncherImpl.java:839)
	at javafx.graphics/com.sun.javafx.application.PlatformImpl.lambda$runAndWait$12(PlatformImpl.java:483)
	at javafx.graphics/com.sun.javafx.application.PlatformImpl.lambda$runLater$10(PlatformImpl.java:456)
	at java.base/java.security.AccessController.doPrivileged(AccessController.java:400)
	at javafx.graphics/com.sun.javafx.application.PlatformImpl.lambda$runLater$11(PlatformImpl.java:455)
	at javafx.graphics/com.sun.glass.ui.InvokeLaterDispatcher$Future.run(InvokeLaterDispatcher.java:95)
	at javafx.graphics/com.sun.glass.ui.gtk.GtkApplication._runLoop(Native Method)
	at javafx.graphics/com.sun.glass.ui.gtk.GtkApplication.lambda$runLoop$10(GtkApplication.java:263)
	... 1 more
```
> I'm not sure what you mean by Pull pdfsam from package manager. - how are you running the app?

What I meant by this is generally pulling the package via any means from nixpkgs and running it.
