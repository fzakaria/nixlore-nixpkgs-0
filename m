From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/networking/wpa_supplicant.nix: failed chown due to Read-only file system
Date: Mon, 01 Jun 2026 19:04:34 +0000
Message-ID: <526488.c4595624252@nixpkgs.nixlore.dev>
In-Reply-To: <526488@nixpkgs.nixlore.dev>
References: <526488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526488#issuecomment-4595624252
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also hit this issue, for (it sounds like) the same reason. Another workaround is placing the file anywhere other than `/etc/wpa_supplicant`, I moved mine back to `/etc/wpa_supplicant.conf`. But originally I had placed it in `/etc/wpa_supplicant` because the release notes say:

> If client certificates, keys or other files are needed, these should be stored under /etc/wpa_supplicant and owned by wpa_supplicant to ensure the daemon can read them.

so I think it's going to be relatively easy to run into this.

Claude wrote me a simple nixos test here which reproduces the issue: https://github.com/NixOS/nixpkgs/compare/master...bmillwood:nixpkgs:wpa_supplicant-extra-config-readonly-test , though I wouldn't necessarily use it verbatim (you'd probably want to cut some of the overly detailed commentary, and of course confirm it actually passes once we've done whatever fix we want to do.)

To clarify something I was initially confused about: it seems like the issue is only when a file in `/etc/wpa_supplicant` gets a readonly mount, e.g. because it's in `extraConfigFiles` or `secretsFile` or whatever. Normal files in `/etc/wpa_supplicant` get chowned fine.
