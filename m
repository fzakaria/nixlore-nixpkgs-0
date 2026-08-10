From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sparrow: 2.4.2 -> 2.5.3, fix native library loading, fix cross compilation
Date: Mon, 10 Aug 2026 19:20:35 +0000
Message-ID: <549066.c5244888319@nixpkgs.nixlore.dev>
In-Reply-To: <549066@nixpkgs.nixlore.dev>
References: <549066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549066#issuecomment-5244888319
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm seeing the following warnings when I start up:
> 
> ```
> ./result/bin/sparrow-desktop -n signet
> WARNING: Unknown module: centerdevice.nsmenufx specified to --add-opens
> WARNING: Unknown module: centerdevice.nsmenufx specified to --add-opens
> WARNING: Unknown module: centerdevice.nsmenufx specified to --add-opens
> WARNING: Unknown module: centerdevice.nsmenufx specified to --add-opens
> WARNING: Unknown module: centerdevice.nsmenufx specified to --add-opens
> 
> (java:4892): Gdk-WARNING **: 03:10:07.258: XSetErrorHandler() called with a GDK error trap pushed. Don't do that.
> ```

I see all of the above have been fixed except `Gdk-WARNING XSetErrorHandler()` and I've verified that it is a known (and benign) issue upstream:

https://github.com/sparrowwallet/sparrow/issues/1519
