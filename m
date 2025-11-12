From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway: coredump starting around mid Sept 2025
Date: Wed, 12 Nov 2025 07:54:13 +0000
Message-ID: <449198.c3520519884@nixpkgs.nixlore.dev>
In-Reply-To: <449198@nixpkgs.nixlore.dev>
References: <449198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449198#issuecomment-3520519884
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, if you look at the backtrace, you can see that the last function that was called in wlroots (generally before libc) was

```
#5  0x00007f3ded8c33f9 in wlr_render_pass_add_texture ()
   from /nix/store/xqj5fl0x0v3yh9l0h9mi817bfplvaza9-wlroots-0.18.2/lib/libwlroots-0.18.so
```

I just searched for `add texture` on the wlroots issue tracker and found [this issue](https://gitlab.freedesktop.org/wlroots/wlroots/-/issues/4015), which links to [this pr](https://gitlab.freedesktop.org/wlroots/wlroots/-/merge_requests/5080).

I can then see that the version you're on 0.18.2, does not contain this patch ([here](https://gitlab.freedesktop.org/wlroots/wlroots/-/blob/0.18.2/render/pass.c?ref_type=tags#L24-25)).
However, 0.18.3 contains it ([here](https://gitlab.freedesktop.org/wlroots/wlroots/-/blob/0.18.3/render/pass.c?ref_type=tags#L24-25)).


Looking at the nixpkgs PRs I can see that it was merged into unstable [here](https://github.com/NixOS/nixpkgs/pull/454868), and [here](https://nixpkgs-tracker.ocfox.me/?pr=454868https://nixpkgs-tracker.ocfox.me/?pr=454868) are the channels it has hit.


But given you are running stable and hasn't been backported, you'll still have the issue.
The reason stable us running wlroots 0.18 and unstable is running 0.19 can be seen [here](https://github.com/NixOS/nixpkgs/blob/c2448301fb856e351aab33e64c33a3fc8bcf637d/pkgs/top-level/all-packages.nix#L2079-L2081).


I've created a manual backport [here](https://github.com/NixOS/nixpkgs/pull/460872), because the bot failed.
Hopefully that will be merged soon.

EDIT: new PR https://github.com/NixOS/nixpkgs/pull/460876
