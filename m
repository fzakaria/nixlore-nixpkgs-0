From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pantheon: desktop severely broken since switch to wayland
Date: Wed, 26 Aug 2026 12:01:01 +0000
Message-ID: <556713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556713
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Since i upgraded my system to 25.11, most components of the Pantheon desktop are severely broken to the point that i can't do my work or even play games. Keyboard and mouse inputs don't work reliably, the desktop and programs crash. I can't even logout! Since no one reported those issues here or fixed them, it seems no one except me uses or cares about Pantheon on NixOS.

I think i have to use another desktop on NixOS or even use another distro that works reliably.

Here is another person (with AMD hardware) who noticed similar issues and considers switching back to elementary OS: https://fosstodon.org/@rasmus91/116482928746324402

My last action before switching is to report the issues i experience, so they are at least known and could potentially be fixed.

I think i made a wrong life choice by choosing Pantheon on NixOS. The Pantheon Desktop is already niche software and using it on NixOS is a too obscure setup to be properly tested and maintained. I don't think people using GNOME or KDE on a major distro experience such issues.

I don't have the energy to create 100 issues, so i collect them here.

---

### Desktop Session

The desktop crashes regularly, multiple times a week. I loose all unsaved work. This should never happen!

It happens with basic actions like opening another window in a program like Files or closing a tab in a browser. Also when making applications fullscreen, like a YouTube Video in Firefox.

Here you can see the situation where i closed a Tab in Firefox and the image is frozen for half a minute and then the desktop crashed. https://www.youtube.com/watch?v=PyJAemKuONE

I can reliably reproduce this by playing Borderlands 4 for 2 hours. Maybe the game crashes, but that should not bring the whole desktop down.

Crash while nixos-rebuild: https://github.com/NixOS/nixpkgs/issues/556736

### Desktop

1. I currently have 3 screens attached. Sometimes new windows or applications open at the edge of a screen.

Here AppCenter:

https://github.com/user-attachments/assets/10c90e79-3e3e-4f21-8e19-c5728b613e44

The average user who does not know SUPER + mouse drag would not be able to move the window, making it effectively **unusable**.

2. New windows jump: https://youtu.be/T3DN6LYMyyw?si=qkq36D-tRnmT4Pa_&t=7
3. When i start a game from Steam in fullscreen, i can not use the keyboard anymore. It works again when i hit SUPER and click on the game with the mouse.
4. I often can not move a fullscreen game to a different screen with the multitasking view (SUPER + DOWN). It stays on the current screen or the window becomes invisible.
5. Sometimes UI has no text. Here a dialog from Steam:

https://github.com/user-attachments/assets/26499f9d-3798-4799-a84b-b1b2d8e386ad

or this one:

https://github.com/user-attachments/assets/1a93c10d-1159-4622-9537-b3215d038894

### Wingpanel

- Crashes when first clicking on it after booting the system.
- Crashes when clicking on Notifications.
- Crashes when trying to log out for the first time.
- When i ALT-TAB out of a fullscreen game and back into it, wingpanel stays visible.

https://github.com/user-attachments/assets/a354c788-a828-46f6-b552-7457a264c217

### Dock

1. I have it configured to hide when windows overlap. When i move the cursor over the dock, the image refresh rate of the desktop drops severely to about 3 FPS, so moving the cursor stutters. Sometimes the whole images freezes for multiple seconds until the dock appears.

Demo: https://youtu.be/bDbo5q2-ecw?si=sj1scZGXIHTZ5QZ8&t=66

This does not happen with a freshly booted system, but when i have Firefox with 2000+ tabs open that use most of the RAM.

2. Opened applications are not shown in the dock, like Logseq AppImage or others opened from terminal.

### Fullscreen

When i put a playing YouTube video in Google Chrome in Fullscreen mode, all paused videos in other windows start playing.

When i put a playing YouTube video in Google Chrome in Fullscreen mode, the window is no longer active, so i can't pause it by pressing spacebar. I have to click on it first.

### Tooltips

Tooltips are not displayed next to the UI element, but on a different locations on the screen. This is one of handred small annoyances which makes the desktop feel completely broken.

Here an example with Wingpanel, but also happen with other programs like Firefox.

Demo: https://youtu.be/HUxZFyn4AZs?si=CTaTYV0AcblCWM4j&t=4

https://github.com/user-attachments/assets/7ffde303-dd73-410e-90e2-9a1107e76e54

### Mouse Input

Sometimes the system does not recognize any mouse input like clicking or scrolling in a specific area of the screen. It does work fine in other areas.

Demo: https://www.youtube.com/watch?v=VDSlB7ctL_k

The system was swapping from having many YouTube tabs open. Maybe that causes such issues. 83% RAM and 44% SWAP used. It also had a load average of 10.5.

### Keyboard Input

Sometimes the system does not recognize keyboard input like text or shortcuts. Controlling the desktop like with SUPER + ARROW KEYS or switching to TTY with ALT + F1 still works. It works again after few minutes.

When the mouse input did not work with the cursor in an area, i also can't input text with the keyboard. It works again when i move the cursor outside that area.

Demo: https://www.youtube.com/watch?v=d-O9R60Mh9k

### Copy & Paste

Selected text is often not copied on first try when i hit the Copy key on my keyboard (a have that function configured on a key on my Ergodox EZ).

### Drag & Drop

It does often not work to drag & drop a file, link or selected text from one program into another. This does work on macOS and often on Windows.

For example i can't drag a link from Discord Desktop App into Google Chrome, to create a new tab there.

### File-Selector Dialog

Most of the time it does not show previews for images, making it impossible to select the right image. If previews are shown, they are too small.

https://github.com/user-attachments/assets/a70985bc-d743-45d2-8ee7-166b8b141296

### GTK Stylesheet

Some Windows and Dialogs have no window decoration and with the theme it is sometimes hard to understand what is selected.

For example in this dialog in Gimp, i think there should be a dark dot in the selected circle.

https://github.com/user-attachments/assets/3f7c893d-6a4f-4868-9416-86d0ac9543e0

When enabling "Native Title bar" in Electron apps, the bar is tiny and the x to close the applications is not visible or hard to hit. Check Logseq, Element.

https://github.com/user-attachments/assets/2bf46e16-5bd2-4705-8249-e60fdb80a42d

### Autostart

1. Every time i log in to my desktop, the e-mail client opens and wants to be configured. I don't use it, so it's annoying that i have to close it every time!

https://github.com/user-attachments/assets/c71827a1-3242-4aad-81ed-082c4f210716

3. There are entries without name or broken text (`gnome-`).
https://github.com/user-attachments/assets/14b85ff0-f9dd-4795-9962-b878a513f225

### Terminal

The Icon for "New Tab" is not displayed. You can still click there.

https://github.com/user-attachments/assets/ec23d4f3-0599-44b5-bdd9-3e9a5fd6aec3

### Monitor

The GUI lags and hang. Rendering 1 frame every 5 seconds. Freezing for many seconds when interacting. It uses 110% CPU. This should be the last app stopping to work, because you need it to recover the system.

https://github.com/user-attachments/assets/0fd1d280-6ade-4fed-b6eb-06e2715cdae6

https://github.com/user-attachments/assets/27e41a94-c25b-43f0-a8d4-6cfd3a67754c

The system was swapping from having many YouTube tabs open. Maybe that causes such issues. 83% RAM and 44% SWAP used. It also had a load average of 14.53.

Demo: https://www.youtube.com/watch?v=njKdJsMndMo

### Files

The shown free disk space is wrong.

`df -h` and `dfc` report 60 G free. In Files when i hover over the disk it says 64.3 GB. When i look in the properties in files, it says 164.4 GB free!

https://github.com/user-attachments/assets/ef3c04eb-c3f2-4d49-b967-abc2c7728d53

### Web

The image rendering glitches after playing a video for few minutes, e.g. on YouTube:

https://github.com/user-attachments/assets/a3bf4187-af5b-4337-8415-6e3d15b964b4

Sometimes pages are not rendered, here Wikipedia:

https://github.com/user-attachments/assets/8404e9fb-ea22-400c-bc94-c9a4d19b0739

This software should have never been shipped to users. I don't think we can do anything about that. elementaryOS needs to ship a working browser.

### Code

Here the Icon for "New Tab" is also not displayed.

https://github.com/user-attachments/assets/29e10e20-67b2-479c-8c15-a87dfb9b1bb5

When closing one window, all windows get closed. When started again, all tabs are closed, **loosing data** from all tabs that where not saved with file name.

Demo: https://youtu.be/T3DN6LYMyyw?si=gY_B0om1oxE-nFkD&t=88

...

I might add more issues later when i notice them again.

### Steps to reproduce

1. Use Pantheon on NixOS

### Expected behaviour

Features should work. No errors or crashes.

### Relevant log output

### Additional context

Is anyone using Pantheon without issues? Maybe the stability issues are caused by the GPU driver, but i had so much issues with AMD that i switched to Nvidia, but there i also often have crashes of the GPU driver.

I'm not sure if Pantheon should be removed from NixOS. Not sure how successful other distros are with packaging it.

Ultramarine Linux removed Pantheon in version 40 (06-2024), because of declining downloads and it stopping to work entirely.
https://wiki.ultramarine-linux.org/en/welcome/#what-happened-to-pantheon

I asked in Matrix Chat if anyone has any current experience with Pantheon, but no one responded. Evidence that i am the only one who uses it.

### Hardware

- CPU: Intel Core i9-9900K (16) @ 5.0 GHz
- GPU: NVIDIA RTX 4070
- 64 GB DDR4 (+ 72 GB SWAP)
- Sata SSD

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.46, NixOS, 26.05 (Yarara), 26.05.8409.f4f698677b11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"agenix, home-manager-26.05.tar.gz, nixos-26.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/4z3d25r8y8zhs260am6lb9iq8j99nvfp-nixos-26.05/nixos`

### Notify maintainers

@NixOS/pantheon

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/556713
