From: "maikelthedev" <maikelthedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dino Messenger with no default config (sound off) compared to versions elsewhere.
Date: Sat, 13 Dec 2025 18:07:33 +0000
Message-ID: <469614.c3649674487@nixpkgs.nixlore.dev>
In-Reply-To: <469614@nixpkgs.nixlore.dev>
References: <469614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469614#issuecomment-3649674487
X-GitHub-Login: maikelthedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream maintainer here.
>
> This `notification-sound` plugin was not meant to be an "optional" feature. This is a hack for systems that don't have a notification daemon or run a notification daemon without sound support. It's also a demo on how to do platform-specific plugins for notification systems (e.g. to cater to Windows or macOS notification systems).
>
> I don't use that option and on a regular GNOME or KDE, I will still get notification sounds (if I don't turn them off, which is configured in the system settings, not in Dino).
>
> https://github.com/user-attachments/assets/761c642c-cb59-4b04-a90d-a284cc91f313
>
> Just because code exists doesn't mean it's meant to be delivered to everyone. For all of these options that are `disabled` by default and that NixOS override the default to enable them, there is good reason why they have been disabled:
> - `plugin-notification-sound`: Because on many systems it will cause double notification sound (the one from the notification daemon and the one from the plugin). There's unfortunately no universal way to discover if the notification daemon will do a sound, but also it seems much better to have that done by the notification daemon in general rather than copying the logic into every app.
> - `plugin-rtp-h264` due to licensing issues and poor performance of software codec implementations
> - `plugin-rtp-vaapi` due to instability and issues on some GPUs and drivers (reported issues include system/GPU crashes and significant glitches)
> - `plugin-rtp-vp9` due to issues with higher packet loss on some systems and higher latency only to gain better compression for high resolution webcams (that are very rare on supported systems)
> - `plugin-rtp-msdk` as it may trigger the same issues as `plugin-rtp-vaapi`.
>
> The issues related to stability of hardware encoding/decoding probably have improved by now. Our plan is to start to selective enable VAAPI based on a GPU allow- or denylist, which is not uncommon in other software as well.
>
> Anyway, now you know: Things being disabled by default means that us, the upstream developers, consider this the best option. You, the NixOS package maintainers, are always open to override the default if you consider it better for your users. We will then direct your users here if they have problems due to such decision, which is exactly why this issue was opened in first place (user assuming it's a bug in Dino that they can't turn notification sounds off).
>
> If you really feel you want to provide this notification plugin, there's also the option to package it independently. Alpine does it like that, meaning that users that want to have it, will install the package dino-notificationsound in addition to the dino package.

The fact the package was added without understanding what any of these packages do puts into question why was the choice made of altering defaults **at all** and pushing them to NixOS 25.11

Can we all agree there needs to be better quality control on the NixOS side about this or at the very least not alter defaults without a reasonable cause ?
