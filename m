From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Java AWT TrayIcon doesn't work on GNOME: hard-coded `/usr/bin/gnome-shell` in UNIXTookit
Date: Sat, 16 Nov 2024 03:23:36 +0000
Message-ID: <356340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356340
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Java programs using AWT TrayIcon cannot create tray icons on NixOS GNOME, due to the hard-coded `/usr/bin/gnome-shell` in private method `UNIXTookit.getGnomeShellMajorVersion`.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Enable AppIndicator extension on GNOME
2. Make sure `javac` and `java` are in PATH, e.g. through `nix-shell -p jdk`
3. Save the following code as `SimpleTray.java`
```java
import java.awt.*;
import java.awt.image.*;

public class SimpleTray {
    public static void main(String[] args) throws AWTException {
        System.out.println(SystemTray.isSupported());
        TrayIcon trayIcon = new TrayIcon(new BufferedImage(16, 16, BufferedImage.TYPE_INT_RGB), "Simple Tray");
        SystemTray.getSystemTray().add(trayIcon);
    }
}
```
4. `javac SimpleTray.java && java SimpleTray`

## Expected behavior

The Java program should print "true" in stdout, and a tray icon should show up until Ctrl+C is pressed.

## Screenshots
![图片](https://github.com/user-attachments/assets/23622996-63be-4c2b-852b-4055ee802657)

## Additional context

Tested on jdk11, jdk17 and jdk21, and this issue exists on all of them.

A workaround is to use an FHS env with `/usr/bin/gnome-shell`, e.g.
```nix
{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSUserEnv {
  name = "java-tray-test";
  targetPkgs = p: with p; [
    jdk
    gnome-shell
  ];
}).env
```
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

## Notify maintainers

@NixOS/java

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356340
