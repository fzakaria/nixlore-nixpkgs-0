From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable: depends on insecure libsoup_2_4
Date: Tue, 29 Jul 2025 19:25:40 +0000
Message-ID: <429268.c3133768000@nixpkgs.nixlore.dev>
In-Reply-To: <429268@nixpkgs.nixlore.dev>
References: <429268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429268#issuecomment-3133768000
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I tried making a patch but I'm not familiar enough with patches or osm-gps-map. I just applied the patches from the Debian repo (except I removed the part where it patches the .github folder, since the release tarball doesn't include it) and changed the existing patch to be applied after the Debian ones. The build still looks for libsoup-2.4:

```
...
checking pkg-config is at least version 0.9.0... yes
checking for glib-2.0 >= 2.16... yes
checking for gtk+-3.0 >= 3.0... yes
checking for cairo >= 1.8... yes
checking for libsoup-2.4... no
configure: error: Package requirements (libsoup-2.4) were not met:

No package 'libsoup-2.4' found

Consider adjusting the PKG_CONFIG_PATH environment variable if you
installed software in a non-standard prefix.

Alternatively, you may set the environment variables SOUP24_CFLAGS
and SOUP24_LIBS to avoid the need to call pkg-config.
See the pkg-config man page for more details.
```

I'm not sure what's the best way to proceed, and I also don't know enough to try to rebase the upstream libsoup-3 upgrade onto the 1.2.0 release. Should I try to add another patch to change this check to look for libsoup-3.0?
