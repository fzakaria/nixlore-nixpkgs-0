From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jagex-launcher: init at 0.1.8
Date: Sun, 13 Sep 2026 17:04:12 +0000
Message-ID: <547255.r5191432645@nixpkgs.nixlore.dev>
In-Reply-To: <547255@nixpkgs.nixlore.dev>
References: <547255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547255#pullrequestreview-5191432645
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Couple of notes in my testing:

- Web login does not work. Infinitely waits for the authentication after putting in the MFA token. In-app login works fine.
- RuneLite never launches for me. Log:
```
11:53:47.999 (main) › Platform and architecture detected: linux (x64)
11:53:48.007 (main) › Detected user timezone: America/Chicago (GMT-05:00)
11:53:48.007 (main) › Application startup initiated.
11:53:48.008 (main) › main window already destroyed
Fontconfig error: "/etc/fonts/local.conf", line 6: junk after document element
11:53:48.104 (main) › APPIMAGE env is not defined, current application is not an AppImage
Error: net::ERR_CERT_AUTHORITY_INVALID
    at SimpleURLLoaderWrapper.<anonymous> (node:electron/js2c/browser_init:2:142646)
    at SimpleURLLoaderWrapper.emit (node:events:509:28)
Error: net::ERR_CERT_AUTHORITY_INVALID
    at SimpleURLLoaderWrapper.<anonymous> (node:electron/js2c/browser_init:2:142646)
    at SimpleURLLoaderWrapper.emit (node:events:509:28)
Error: net::ERR_CERT_AUTHORITY_INVALID
    at SimpleURLLoaderWrapper.<anonymous> (node:electron/js2c/browser_init:2:142646)
    at SimpleURLLoaderWrapper.emit (node:events:509:28)
11:53:54.790 (main) › Preparing RuneLite launch.
11:53:54.791 (main) › Checking for existing game client installation. {
  installPath: '/home/keenan/.local/share/Jagex Launcher/games/runelite/RuneLite.AppImage'
}
11:53:54.791 (main) › Launching RuneLite for character: BuppiFaless.
11:53:54.797 (main) › Launched RuneLite.
```
Launching the RuneLite appimage on its own:
```
RuneLite.AppImage installed in /home/keenan/.cache/appimage-run/418aba881d2f5fd5c717c84429c13ded6cee0c3f70412c95957b85fd85d75536
2026-09-13 16:49:36 GMT [main] INFO  net.runelite.launcher.Launcher - RuneLite Launcher version 2.8.0
2026-09-13 16:49:36 GMT [main] INFO  net.runelite.launcher.Launcher - Launcher configuration:
 debug: false
 nodiffs: false
 skip tls verification: false
 noupdates: false
 safe mode: false
 ipv4: false
 scale: system
 client arguments: none
 jvm arguments: none
 hardware acceleration mode: AUTO
 launch mode: AUTO
2026-09-13 16:49:36 GMT [main] INFO  net.runelite.launcher.Launcher - OS name: Linux, version: 7.2.4-cachyos-lto, arch: amd64
2026-09-13 16:49:36 GMT [main] INFO  net.runelite.launcher.Launcher - Using hardware acceleration mode: OFF
Fontconfig error: "/etc/fonts/local.conf", line 6: junk after document element
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of client-1.12.38.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of http-api-1.2.23.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of okhttp-3.14.9.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of okio-1.17.2.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of discord-1.4.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of rlawt-1.8.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of slf4j-api-1.7.25.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of logback-classic-1.2.9.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of logback-core-1.2.9.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of jopt-simple-5.0.1.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of guava-23.2-jre.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of guice-4.1.0-no_aop.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of javax.inject-1.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of aopalliance-1.0.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of gson-2.8.5.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of flatlaf-3.2.5-rl4.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of commons-text-1.2.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of commons-lang3-3.7.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of jna-5.9.0.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of jna-platform-5.9.0.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of jsr305-3.0.2.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of protobuf-javalite-3.21.12.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of lwjgl-3.3.2.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of lwjgl-opengl-3.3.2.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of lwjgl-opencl-3.3.2.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of injected-client-1.12.38.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of json-20090211.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of lwjgl-3.3.2-natives-linux.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of lwjgl-opengl-3.3.2-natives-linux.jar
2026-09-13 16:49:37 GMT [main] INFO  net.runelite.launcher.Launcher - Verified hash of runelite-api-1.12.38-runtime.jar
```
Could be user error. [I have appimage-run](https://github.com/keenanweaver/nix-config/blob/c4cb3863a919e86c90bf44fcc9fba50b9907a0af/modules/profiles/desktop/profile.nix#L70). RuneLite from nixpkgs works fine, just seems to be the appimage causing problems for me.
