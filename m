From: "jkhmtx" <jkhmtx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.rtl8852bu: unstable-2025-05-18 -> unstable-2026-10-02; unbreak for kernel 6.18
Date: Sat, 17 Oct 2026 20:10:55 +0000
Message-ID: <572587.c6240218662@nixpkgs.nixlore.dev>
In-Reply-To: <572587@nixpkgs.nixlore.dev>
References: <572587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572587#issuecomment-6240218662
X-GitHub-Login: jkhmtx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for this! I checked a few things:
>
>     * The hash is correct, and the move to `rtl8852bu-20250826` is needed because the old repo is gone (404).
>
>     * The `postPatch` substitutions still match the new Makefile.
>
>     * I built it on x86_64-linux for linux_6_1 (6.1.189), linux_6_6 (6.6.158), linux_6_12 (6.12.112), the default kernel (6.18.55) and latest (7.2.9). All 5 build, and each output contains `8852bu.ko`. I didn't test it on real hardware.
>
>
> About the patch: on mainline kernels, `drvwrap` was removed in 6.8 (49a78b05d5ca, "USB: core: Use device_driver directly in struct usb_driver and usb_device_driver"), so upstream's `>= 6.8` check is correct there. The build failed because that change was backported to stable 6.1.188 and 6.6.157. With the patch, 6.1.0–6.1.187 and 6.6.0–6.6.156 would break, but nixpkgs doesn't ship those, so this is fine for us. Could you update the patch title or add a comment to explain the backport? A more exact check would also be good to send upstream:
>
> ```c
> #if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 6, 157)) || \
>     (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 188) && LINUX_VERSION_CODE < KERNEL_VERSION(6, 2, 0)) || \
>     (LINUX_VERSION_CODE < KERNEL_VERSION(2, 6, 19))
> ```
>
> Small things:
>
>     * The version should use the commit date, `unstable-2026-10-02`, not `2026-10-10`.
>
>     * Typo in the comment: "rlt8832bu" should be "rtl8832bu".
>
>     * Maybe move the 7.2 comment next to `meta` instead of above `pname`.
>
>     * (Optional) `linuxPackages_latest` is already 7.2 now. If the in-tree driver covers these chips there, a follow-up could mark the package broken for kernels `>= 7.2`. It still builds there, though, so no need to do it in this PR.

@kamadoatsafebase, thank you for the review!

I took all of your feedback (8a78d7a7fc9537935dc30d866450fc9867b3c9e6), with the exception of the optional final scope - I can't agree we should make usage of the driver "breaking" in 7.2, on the basis that 1) the NixOS configuration still builds and works well despite the unnecessary inclusion of the driver, and 2) I am ignorant of the policy of NixOS maintainers in the case where a 3rd party driver becomes unnecessary (but harmless).

Retested with real hardware on the new commit.

As a general good faith gesture, I decided to port the patch to upstream here: https://github.com/morrownr/rtl8852bu-20250826/pull/27
