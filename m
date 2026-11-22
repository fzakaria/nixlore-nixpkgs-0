From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aws-lc: allow building with prefixed symbols
Date: Sun, 22 Nov 2026 06:32:50 +0000
Message-ID: <581545.c7075388761@nixpkgs.nixlore.dev>
In-Reply-To: <581545@nixpkgs.nixlore.dev>
References: <581545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581545#issuecomment-7075388761
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately, it's only possible-*ish* to install aws-lc and openssl in parallel. while it's certainly possible to have both installed on the same system, linking aws-lc and openssl into the *same* binary often causes symbol conflicts, where functionality from one impl silently gets swapped for another or other incorrect behaviors like that. while this would not be a concern in the ideal world, many upstreams are simply not principled with their dep trees. it's very often that rust packages will pull in native-tls from one dependency and rustls+aws-lc from another, for example. that ends up being a much more insidious failure mode in my opinion. thus, we defaulted to the often-but-not-always compatible approach, with a fallback flag to go back to the openssl-shim-like behavior. *ideally* this is a problem we'd not have to deal with at all, but unfortunately openssl occupies a somewhat privileged position as the "original" fork and being *the* libcrypto/libssl in most linux-y spaces.

additionally, it's simply not the case that aws-lc is a drop-in replacement for openssl. they've stripped out old algorithms, implemented various functionality differently, are at best compatible with openssl 1.1.1, etc. i certainly don't think it makes sense to assume `.override { openssl = aws-lc; }` makes sense in the general case. however, for programs which do expect a standard libcrypto/libssl interface, and aws-lc works well enough, i think it'd be reasonable for us to expose an `aws-lc-compat` or `aws-lc-shim` package that is equal to `aws-lc.override { withOpenSSLShim = true; symbolPrefix = null; }`, or something like that. if that'd be useful to you, feel free to open a pr for that.
