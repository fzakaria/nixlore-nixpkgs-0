From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wpa_supplicant: add extraConfigFiles to BindReadOnlyPaths
Date: Wed, 20 May 2026 12:36:50 +0000
Message-ID: <513435.c4498453340@nixpkgs.nixlore.dev>
In-Reply-To: <513435@nixpkgs.nixlore.dev>
References: <513435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513435#issuecomment-4498453340
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I had completely forgotten about this PR.

> This still does not solve the problem that wpa_supplicant can't read private keys when necessary from arbitrary locations as would be necessary for some wpa2 enterprise networks. Not sure what to do there…

If you really can't copy the files it needs to /etc/wpa_supplicant, you should add them manually to the sandbox with `BindReadOnlyPaths` (as I see you just did). You can also disable the hardening if you don't care about any of this.

For networks configure via NetworkManager, [Maximilian Güntner](https://gitlab.freedesktop.org/mguentner) made upstream [aware](https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/work_items/1876) of the hardening in NixOS and suggested a change that would avoid your issue by provisioning files to wpa_supplicant directly as bytes (which is already an option), rather than as paths to files. So far they haven't replied, though.
