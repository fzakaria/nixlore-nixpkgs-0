From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] glycin-thumbnailer: init at 2.1.1
Date: Sun, 31 May 2026 23:13:46 +0000
Message-ID: <503377.c4588522022@nixpkgs.nixlore.dev>
In-Reply-To: <503377@nixpkgs.nixlore.dev>
References: <503377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503377#issuecomment-4588522022
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see glycin-thumbnailer is part of default Fedora GNOME / GNOME OS, so I guess we should add this to our `nixos/gnome` `services.gnome.core-apps`?

Hmm, without actually running GNOME OS, I'm not seeing it in [`meta-gnome-core-apps.bst`](https://gitlab.gnome.org/GNOME/gnome-build-meta/-/blob/a389ec31f3066cc48d7e16bff10839f9266dbff8/elements/core/meta-gnome-core-apps.bst) (referenced from `services.gnome.core-apps`).

Interestingly, I'm seeing gst-thumbnailers in [`meta-gnome-core-os-services.bst`](https://gitlab.gnome.org/GNOME/gnome-build-meta/-/blob/b58a0d416832c8453d9e826c597e6b4c82400ade/elements/core/meta-gnome-core-os-services.bst) though. This makes a lot of sense given that totem, which provides a thumbnailer for video files, isn't shipped with GNOME by default anymore. So if I'm not mistaken, we currently don't support video thumbnailing in GNOME out of the box.

We can probably safely add both thumbnailer packages, the only question is where. They are not really core apps, so I'd suggest we add them to `optionalPackages`. If you don't mind, I'd tackle and properly test that in a follow-up PR.

> Do you know if Nautilus would already make use of this if we just add it to `environment.systemPackages`?

Yep, this works out of the box. I've been using glycin-thumbnailer for quite some time now. Confirmed it once again via `G_MESSAGES_DEBUG=all` just to be sure. Although for many formats, other thumbnailers are preferred by Nautilus due to the `XDG_DATA_DIRS` prefixing in the Nautilus derivation. Maybe we should switch Nautilius and other relevant GNOME apps over to glycin as well at some point.
