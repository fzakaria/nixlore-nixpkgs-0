From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proton-pass-cli: `Error: Error creating client features` when using gnome-keyring
Date: Fri, 06 Mar 2026 20:13:35 +0000
Message-ID: <497155.c4013899980@nixpkgs.nixlore.dev>
In-Reply-To: <497155@nixpkgs.nixlore.dev>
References: <497155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497155#issuecomment-4013899980
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to look at the difference between Gnome and Cosmic. Anyways, the experience on Wayland is currently mediocre because the session isn't stored across reboots. See [Keyring Storage](https://protonpass.github.io/pass-cli/get-started/configuration/#1-keyring-storage-default)

> On Linux, using a keyring integration that uses D-Bus to communicate with the Secret Service API would be preferred. However, D-Bus is not available in headless environments (containers, SSH sessions without X11, distroless images, etc.).
> 
> To work around this limitation, the Linux keyring library is configured to store secrets in the kernel keyring (kernel key retention service). This approach:
>
> - Stores the encryption key in kernel memory
> - Does not require D-Bus or a graphical session
> - Secrets are cleared on system reboot
>
> This is a known limitation when running in headless Linux environments.

I need to look into that when I have some time.
