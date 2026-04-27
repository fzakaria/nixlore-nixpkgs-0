From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: improve webroot handling
Date: Mon, 27 Apr 2026 07:08:32 +0000
Message-ID: <510615.rc3145446597@nixpkgs.nixlore.dev>
In-Reply-To: <510615.rc3141880122@nixpkgs.nixlore.dev>
References: <510615@nixpkgs.nixlore.dev> <510615.rc3141880122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510615#discussion_r3145446597
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -1281,6 +1269,21 @@ in
> [...]
> +            dir
> +            (dir + "/.well-known")
> +            (dir + "/.well-known/acme-challenge")
> +          ]) webroots)
> +          (dir: {
> +            "d" = {
> +              inherit user;
> +              group = "acme";

> This doesn't change the ownership of any parents of the acme webroot, only of the webroot itself, .well-known, and acme-challenge.

For future self, I just want to note this does still worry me.
The previous logic would ensure the webroot directory exists without changing existing parent directory permissions. I could be wrong but the "d" directive forces a chmod? My concern is it could break some app if webroot matches document root. However, this is not the default for webroot in any web server (it is a distinct directory) and so I'm happy to enforce a best practice and fix later if necessary.
