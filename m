From: "bluelinden" <bluelinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aseprite: 1.3.13 -> 1.3.15.3
Date: Tue, 30 Sep 2025 21:26:50 +0000
Message-ID: <445859.c3353859310@nixpkgs.nixlore.dev>
In-Reply-To: <445859@nixpkgs.nixlore.dev>
References: <445859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445859#issuecomment-3353859310
X-GitHub-Login: bluelinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the skia-aseprite build fails for me on NixOS 25.11, the reason is that it's attempting to clone closed-source Google tests, defined [here](https://github.com/google/angle/blob/a38f60eaa3375140dec6640f10408bdfe1dc2ebd/DEPS#L822).

according to [this line](https://github.com/google/angle/blob/a38f60eaa3375140dec6640f10408bdfe1dc2ebd/DEPS#L36) it shouldn't be including them by default, so i don't know what's going wrong.

```
Checking connectivity: 171901, done.
       > Cloning into '/nix/store/98416v855l8r72r05snmpd84kq1qq8l5-angle-21d124c/third_party/gles1_conform'...
       > fatal: could not read Username for 'https://chrome-internal.googlesource.com': No such device or address
       > fatal: clone of 'https://chrome-internal.googlesource.com/angle/es-cts' into submodule path '/nix/store/98416v855l8r72r05snmpd84kq1qq8l5-angle-21d124c/third_party/gles1_conform' failed
       > Failed to clone 'third_party/gles1_conform'. Retry scheduled
       > Cloning into '/nix/store/98416v855l8r72r05snmpd84kq1qq8l5-angle-21d124c/third_party/gles1_conform'...
       > fatal: could not read Username for 'https://chrome-internal.googlesource.com': No such device or address
       > fatal: clone of 'https://chrome-internal.googlesource.com/angle/es-cts' into submodule path '/nix/store/98416v855l8r72r05snmpd84kq1qq8l5-angle-21d124c/third_party/gles1_conform' failed
       > Failed to clone 'third_party/gles1_conform' a second time, aborting
       For full logs, run 'nix log /nix/store/y727qjs9rjz20aw7c79ah8xg1yszl9d6-angle-21d124c.drv'.
```
