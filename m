From: "mrshiposha" <mrshiposha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_namespace configuration
Date: Sun, 26 Apr 2026 20:09:39 +0000
Message-ID: <504392.c4322897931@nixpkgs.nixlore.dev>
In-Reply-To: <504392@nixpkgs.nixlore.dev>
References: <504392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504392#issuecomment-4322897931
X-GitHub-Login: mrshiposha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, I mixed up things a bit. A separate option (`SCONFIG_DIR`) governs where the module configs will be looked up.

In order to pam_namespace to function properly again, we'd need to set the `sconfigdir` to `/etc/security`. It is just simply omitted in nixos-25.11. The nixos-25.05 set `sconfigdir` option explicitly.

NOTE: This option [defaults to `<sysconfdir>/security`](https://github.com/linux-pam/linux-pam/blob/032fea2c978dfd00cf8b5778ae5441950b16357c/meson.build#L76-L79), that's why it now points to nix store.
