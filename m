From: "Jysve" <Jysve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Sun, 28 Dec 2025 06:11:25 +0000
Message-ID: <431371.c3694490378@nixpkgs.nixlore.dev>
In-Reply-To: <431371@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#issuecomment-3694490378
X-GitHub-Login: Jysve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let’s fix these issues someday.

Problems
1. It seems that Dingtalk requires specific runtime dependencies to function properly. Missing GSettings schemas cause the application to crash with errors like:
   ```
   (com.alibabainc.dingtalk:225556): GLib-GIO-ERROR **: 11:17:48.693: No GSettings schemas are installed on the system
   ```
   When any modules related to doc files are activated, the docs tab enables access to the documentation feature, though the message tab cannot.

---

2. Additionally, the logs for the tray and notifications appear to be normal when running:
   ```bash
   /nix/store/.../bin/dingtalk > debug.log && grep -C 5 -E 'error|notif' debug.log
   ```
   However, `dingtalk` only plays sound effects. Has `dingtalk` removed the desktop notifications option now? On my side, it looked like the screenshot below and there were no more options:
   ![image](https://github.com/user-attachments/assets/4a9eb2dd-7e28-4267-89cc-422ffa7aa52a)

---

3. When switching to the chat window from another tab, the tab occasionally freezes, accompanied by unreadable junk logs generated in the background. By the way, `dingtalk` may display the keyboard input area twice.

---

4. Clicking "forgot password" in the login menu triggers the following error:
   ```
   /nix/store/4zly4fk8fh257ya55f032wpj11bdjjp0-nss-3.112.2/lib/libnss3.so: version 'NSS_3.113' not found (required by /nix/store/bgpqygg0nb98441gxn58ana8ps6j7f3r-firefox-146.0/lib/firefox/libxul.so)
   Couldn't load XPCOM.
   ```
   After this error, nothing happens at all.

---

5. When opening a video in the default browser integrated with Dingtalk, the audio continues to play even after the user closes Dingtalk.

---

6. Under Wayland, any module using a floating window disappears immediately when the cursor is moved. No related logs are left.
