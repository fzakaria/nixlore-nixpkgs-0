From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] samba: avoid shebang patching by using correct wrapPython
Date: Sat, 24 Jan 2026 23:12:24 +0000
Message-ID: <480390.r3703001377@nixpkgs.nixlore.dev>
In-Reply-To: <480390@nixpkgs.nixlore.dev>
References: <480390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480390#pullrequestreview-3703001377
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

the native x86_64-linux result is missing `bin/dumpmscat`, i think this line from the build log is relevant:

(doronbehar:pkg/samba):
```
Checking for program 'asn1Parser'                                                               : not found
WARNING: ans1Parser hasn't been found! Please install it (e.g. libtasn1-bin)
```

(doronbehar:pkg/samba~5 i.e. PR base):
```
Checking for program 'asn1Parser'                                                               : /nix/store/xm10vf9iv2dr0wlrk43c4cbnh6siqj55-libtasn1-4.20.0-dev/bin/asn1Parser
```

on the bright side, `pkgsCross.aarch64-multiplatform.samba` now uses shebangs for the correct architecture in `bin/samba-log-parser` etc! so this is a clear win if you can make sure native doesn't regress (i.e. restore `$out/bin/dumpmscat` by providing it `asn1Parser` a.k.a. `libtasn1.dev`).
