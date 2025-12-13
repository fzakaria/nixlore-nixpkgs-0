From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dino Messenger with no default config (sound off) compared to versions elsewhere.
Date: Sat, 13 Dec 2025 19:52:58 +0000
Message-ID: <469614.c3649752431@nixpkgs.nixlore.dev>
In-Reply-To: <469614@nixpkgs.nixlore.dev>
References: <469614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469614#issuecomment-3649752431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This `notification-sound` plugin was not meant to be an "optional" feature. This is a hack for systems that don't have a notification daemon or run a notification daemon without sound support. It's also a demo on how to do platform-specific plugins for notification systems (e.g. to cater to Windows or macOS notification systems).
> 
> I don't use that option and on a regular GNOME or KDE, I will still get notification sounds (if I don't turn them off, which is configured in the system settings, not in Dino).

Thanks for clarification and that is good to know! I would wish that this would be reflected here https://github.com/dino/dino/blob/master/meson_options.txt#L10 or here https://github.com/dino/dino/wiki/Build#:~:text=-dplugin-notification-sound%3Denabled . Then we would probably have caught that.

> Just because code exists doesn't mean it's meant to be delivered to everyone. For all of these options that are `disabled` by default and that NixOS override the default to enable them, there is good reason why they have been disabled:

Then they should probably be marked with experimental or so. Then we would probably not have them enabled per default. We are so used to people disabling features per default to not confuse people that they actually need those dependencies or to reduce default depencies or something, usually an option being auto or disabled is not a pretty strong indication if it is ready to enable for everyone or not.

> Our plan is to start to selective enable VAAPI based on a GPU allow- or denylist, which is not uncommon in other software as well.

That is probably not a good idea. Chrome/Firefox do the same and the standard advice on eg ArchWiki is to ignore those to get things working. 

> If you really feel you want to provide this notification plugin, there's also the option to package it independently. Alpine does it like that, meaning that users that want to have it, will install the package dino-notificationsound in addition to the dino package.

That will probably not work out of the box as dino probably only searches for plugins in its install path and it is not possible to install packages there.

Edit: see https://github.com/dino/dino/blob/197adcd2953ac0f56cd18e686fd2ba1f20b5de33/meson_options.txt#L1
