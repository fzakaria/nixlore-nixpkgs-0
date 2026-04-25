From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: avoid crashing when fds are closed during switch by using `systemd-run --wait --verbose` instead of `systemd-run --pipe`
Date: Sat, 25 Apr 2026 00:45:27 +0000
Message-ID: <506897.c4317257155@nixpkgs.nixlore.dev>
In-Reply-To: <506897@nixpkgs.nixlore.dev>
References: <506897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506897#issuecomment-4317257155
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well `journalctl`'s default output mode will not output color codes even if they were logged to the journal. They're there though, and can be seen with `--output=cat`.

https://github.com/user-attachments/assets/373e8024-65fa-495e-a1a6-10039486a296

But yes, if the program itself decides not to output color because it's not connected to a tty, then that's another thing. Just saying that the previous screenshot showing lack of color would have lacked color whether the program had been outputting it or not, because the non-cat mode of `journalctl` doesn't do that.
