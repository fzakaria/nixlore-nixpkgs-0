From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balsa: update to webkitgtk_4_1
Date: Sun, 19 Oct 2025 07:45:44 +0000
Message-ID: <453331.r3354028808@nixpkgs.nixlore.dev>
In-Reply-To: <453331@nixpkgs.nixlore.dev>
References: <453331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453331#pullrequestreview-3354028808
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`webkitgtk` is being found, according to meson log, both `x86-64-linux` and `aarch64-linux`:
```
Run-time dependency webkit2gtk-4.1 found: YES 2.50.1
```
The app does start, though i did not test whether it works properly (i did not want to give it an actual email).

Build succeeds at least on linux. Meta says this package supposedly supports darwin too, yet `webkitgtk` (both 4.0 and 4.1 abi) is unavailable on darwin. A Mac-port does exist (see https://ports.macports.org/port/balsa/details/), but the solution there is to just build `webkitgtk` for mac too. Maybe it makes sense to adjust the meta to linux-only? Not sure.

Diff looks good though, this does add webkitgtk back indeed :)

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
