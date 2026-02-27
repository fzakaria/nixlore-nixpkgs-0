From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot/limine: improve module
Date: Fri, 27 Feb 2026 13:40:09 +0000
Message-ID: <494822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494822
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The limine boot module currently has a couple of problems that i would like to have resolved:

1. Xen isn't signed when secureBoot is enabled, causing chain loading to fail
2. Registering limine with efi uses 2 commands but is possible (and cleaner) to do in 1 command
3. Registering limine with efi lacks error handling, which makes debugging issues like #493017 more difficult and slow
4. Even with efiInstallAsRemovable limine should probably be registered in the efi
5. `sbctl` is being pulled in regardless of the state of `secureBoot.enable`

There were more but i forgot...
I will try to fix these when i have the time.

I noticed sporadic crashes of the script but couldn't reproduce them with the output visible (i use nh).
I will try to fix the crashes when i actually manage to get the logs.

cc @johnrtitor @lzcunt @Prince213 @ryand56

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494822
