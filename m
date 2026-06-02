From: "markwellis" <markwellis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: wrapper drops TZDIR causing applications to fail to parse time zone
Date: Tue, 02 Jun 2026 17:49:33 +0000
Message-ID: <526193.c4605440496@nixpkgs.nixlore.dev>
In-Reply-To: <526193@nixpkgs.nixlore.dev>
References: <526193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526193#issuecomment-4605440496
X-GitHub-Login: markwellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here on 26.05 with LD_LIBRARY_PATH,  also in glibc's unsecvars.h

This caused me a big problem with scanning, as `hardware.sane.extraBackends` is silently broken because the dll backend path is added to [env.LD_LIBRARY_PATH](https://github.com/NixOS/nixpkgs/blob/26.05/nixos/modules/services/hardware/sane.nix#L34) and it gets unset

GNOME/mutter had this exact problem and fixed it by switching from setcap to rtkit (mutter!2060 (https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/2060)), which got into nixpkgs in https://github.com/NixOS/nixpkgs/commit/185522691f5cd562a80a511b3560844780a58953. I don't think hyprland supports rtkit though
