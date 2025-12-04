From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/niri: add nautilus to systemPackages"
Date: Thu, 04 Dec 2025 06:26:04 +0000
Message-ID: <467223.c3610509610@nixpkgs.nixlore.dev>
In-Reply-To: <467223@nixpkgs.nixlore.dev>
References: <467223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467223#issuecomment-3610509610
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The original commit introduces an unexpected and intrusive side effect: enabling a non-GNOME desktop (such as Niri) causes the GNOME file manager (Nautilus) to be added globally to `environment.systemPackages`.

Have you checked the comment?

> Required for xdg-desktop-portal-gnome's FileChooser to work properly

Have you checked Niri documentation? https://github.com/YaLTeR/niri/wiki/Important-Software#portals

> Note that if you're using the provided resources/niri-portals.conf, you also need to install the nautilus file manager in order for file chooser dialogues to work properly. This is necessary because xdg-desktop-portal-gnome uses nautilus as the file chooser by default starting from version 47.0.

> If you do not want to install nautilus (say you use nemo instead), you can set org.freedesktop.impl.portal.FileChooser=gtk; in niri-portals.conf to use the GTK portal for file chooser dialogues.

What is said here is very clear. The default behavior recognized by the developers of niri is to install nautilus as the file picker, but it also accepts you using gtk's file picker, but that's not the default. The content of this PR strictly reflects the author's meaning very precisely.

If you have questions about why niri pulls in nautilus, ask niri developers why they decided to use xdg-desktop-portal-gnome, and ask gnome developers why they decided to use nautilus as the file picker.

> This behavior violates the NixOS module design principle; modules should not inject arbitrary applications into `environment.systemPackages` by default. Niri is a window manager, not a desktop environment. Enabling a window manager should _not_ install unrelated GUI applications. It also breaks the expectation of minimalism and explicitness.

The first principle of NixOS module design is to allow users to complete the desired environment configuration and run the software through simple settings, not anything else. If you have a better, cleaner idea, you can bring it up and we can discuss it.

Another point I must criticize is that I didn’t see any discussion of the problems it solves in your PR description. Did you just ignore it?
