From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linphonePackages.linphone-desktop-bin: init at 6.1.2
Date: Fri, 06 Feb 2026 13:35:05 +0000
Message-ID: <487595.rc2774187441@nixpkgs.nixlore.dev>
In-Reply-To: <487595@nixpkgs.nixlore.dev>
References: <487595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487595#discussion_r2774187441
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linphone-bin/package.nix b/pkgs/by-name/li/linphone-bin/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  testers,
> +  linphone-bin,
> +  xvfb-run,
> +  dbus,
> +}:
> +let
> +  pname = "linphone-bin";
> +  version = "6.1.0-x86_64";

Didn't see this in my first pass, but versions shouldn't have any architecture suffixes in nixpkgs. You can use `${version}-x86_64` in your fetcher instead if you set `version = "6.1.0";`. This may also require you to adjust your update script.

Also if you're planning to add more architectures in the future, you can do something like this:

https://github.com/NixOS/nixpkgs/blob/04691f35dde9e0cc0f627a57f2b3ea3aa8b720dc/pkgs/by-name/zo/zoom-us/package.nix#L63-L77

https://github.com/NixOS/nixpkgs/blob/04691f35dde9e0cc0f627a57f2b3ea3aa8b720dc/pkgs/by-name/zo/zoom-us/package.nix#L83
