From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Sun, 26 Jul 2026 01:08:15 +0000
Message-ID: <427528.c5081328176@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-5081328176
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have missed `networking.supplicant`.

`client_socket_dir` is now hardcoded to `/run/wpa_supplicant/client`, but only `networking.wireless` was updated. Users of `networking.supplicant.<name>.userControlled` can end up with configs that silently stop working.

Even if `networking.wireless.extraConfigFiles` now covers most use cases and `networking.supplicant.<name>.configFile` is no longer really needed, we should either fix `networking.supplicant` as well or explicitly deprecate it. Silent breakage is frustrating to debug.
