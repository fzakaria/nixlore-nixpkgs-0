From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/console: start vconsole-setup service after local-fs.target
Date: Mon, 04 Aug 2025 10:50:17 +0000
Message-ID: <430883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430883
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the instances where the service might have trouble accessing custom fonts on disk.
```
May 17 19:48:23 Ainz-NIX systemd-vconsole-setup[901]: popen: /nix/store/hragmx5p3izmwinv4441hj5706sxy4xs-gzip-1.13/bin/gzip -d -c /etc/kbd/keymaps/i386/qwerty/us.map.gz: No such file or directory
May 17 19:48:23 Ainz-NIX systemd-vconsole-setup[901]: popen: /nix/store/hragmx5p3izmwinv4441hj5706sxy4xs-gzip-1.13/bin/gzip -d -c /nix/store/bjzji701dz67bfrrwx9smqqyy1pnf2c9-kbd-2.6.4/share/keymaps/i386/qwerty/us.map.gz: No such file or directory
May 17 19:48:23 Ainz-NIX systemd-vconsole-setup[901]: loadkeys: Unable to open file: us: No such file or directory
May 17 19:48:22 Ainz-NIX systemd-vconsole-setup[832]: /nix/store/bjzji701dz67bfrrwx9smqqyy1pnf2c9-kbd-2.6.4/bin/loadkeys failed with exit status 1.
May 17 19:48:22 Ainz-NIX systemd-vconsole-setup[832]: KD_FONT_OP_GET failed while trying to get the font metadata: Invalid argument
May 17 19:48:22 Ainz-NIX systemd-vconsole-setup[832]: Fonts will not be copied to remaining consoles
May 17 19:48:22 Ainz-NIX systemd[1]: systemd-vconsole-setup.service: Main process exited, code=exited, status=1/FAILURE
May 17 19:48:22 Ainz-NIX systemd[1]: systemd-vconsole-setup.service: Failed with result 'exit-code'.
```
Fixes https://github.com/NixOS/nixpkgs/issues/312452

Suggested by @fzakaria [on Discourse](https://discourse.nixos.org/t/systemd-1-failed-to-start-virtual-console-setup/44798/6).

With this fix applied:
```
❯  journalctl -b | grep Console  
Aug 04 16:00:58 Ainz-NIX kernel: Console: colour dummy device 80x25
Aug 04 16:00:58 Ainz-NIX kernel: Console: switching to colour frame buffer device 240x67
Aug 04 16:00:58 Ainz-NIX kernel: Console: switching to colour dummy device 80x25
Aug 04 16:00:58 Ainz-NIX kernel: Console: switching to colour frame buffer device 240x67
Aug 04 16:00:58 Ainz-NIX systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
Aug 04 16:00:59 Ainz-NIX systemd[1]: Starting Virtual Console Setup...
Aug 04 16:00:59 Ainz-NIX systemd[1]: Finished Virtual Console Setup.
```
## Things done

- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tested with my configuration

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/430883
base-commit: 9b40cdee22f4bb66bae46b0edbe6a16c0ed72b8f
