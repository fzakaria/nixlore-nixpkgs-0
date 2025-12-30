From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sawfish: change platforms to linux
Date: Tue, 30 Dec 2025 07:06:35 +0000
Message-ID: <473628.c3698483037@nixpkgs.nixlore.dev>
In-Reply-To: <473628@nixpkgs.nixlore.dev>
References: <473628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473628#issuecomment-3698483037
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa this should fix the build: https://github.com/NixOS/nixpkgs/compare/master...booxter:nixpkgs:sawfish-darwin

That said, when I run sawfish on Xephyr server (note: one needs [this fix](https://github.com/NixOS/nixpkgs/pull/413053) to run xephyr from nixpkgs), I don't see it doing anything useful. Just black screen. I think there are some paths that need wrapping (I already included one for `rep` in the patch above (...suggesting it's broken on Linux too?), but when I run `sawfish-config`, I get:

```
(ins)[nix-shell:~/src/nixpkgs]$ DISPLAY=:1 PATH=$PATH:./result/bin/ FONTCONFIG_FILE=/nix/store/mcxli9wc64k3iscvnxjk8ix1yk5ff3pq-fontconfig-2.17.1/etc/fonts/fonts.conf sawfish-config
*** File error: No such file or directory, gui/gtk-2/gtk
```

Not sure if it's a MacOS issue or the package is generally broken. Is anyone using it for Linux? :)
