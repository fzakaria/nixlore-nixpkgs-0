From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk2: mark broken because it will be removed
Date: Tue, 27 Oct 2026 16:29:03 +0000
Message-ID: <545066.rc4391341413@nixpkgs.nixlore.dev>
In-Reply-To: <545066.rc4389090150@nixpkgs.nixlore.dev>
References: <545066@nixpkgs.nixlore.dev> <545066.rc4389090150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545066#discussion_r4391341413
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtk2/package.nix b/pkgs/by-name/gt/gtk2/package.nix
> @@ -1,179 +1,26 @@
> [...]
> -      "gtk+-2.0"
> -    ]
> -    ++ lib.optionals (gdktarget == "x11") [
> -      "gdk-x11-2.0"
> -      "gtk+-x11-2.0"
> -    ];
> +    # Not removing the gtk2 attribute from pkgs just yet leaves an opportunity
> +    # to migrate reverse dependencies to GTK 3.

That's not the point. If we removed gtk2 we'd also have to remove all reverse dependencies. So by keeping the package (as a broken empty shell) those reverse dependencies can be migrated to GTK3.
