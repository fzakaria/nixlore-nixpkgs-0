From: "codifryed" <codifryed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coolercontrol: 3.1.1 -> 4.1.0
Date: Mon, 23 Mar 2026 08:02:04 +0000
Message-ID: <500680.c4108688853@nixpkgs.nixlore.dev>
In-Reply-To: <500680@nixpkgs.nixlore.dev>
References: <500680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500680#issuecomment-4108688853
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ach, thanks for the info 👍🏼 

>  if you could check for the optional presence of pkg-config and a hwdata module at build time and add a corresponding path to the start of DB_PATHS

Nice and simple. I'll look to get that into the next release.

> status: skipped_no_modprobe

It detects the device id and chip, very good. Now it can't find `modprobe` on the path. It tries to see if there is indeed a modprobe command at each of the paths. If the module is already loaded it's skipped anyway, but is a convenience feature, akin to how sensors-detect works. (We have lots of users whose main issue is loading out-of-tree modules to enable fan control support, mostly on newer hardware.)
Ah, it looks like the `kmod` package is needed for modprobe. Maybe we can add that as optional dependency next time?
