From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tclPackages.expect{,_5}: fix unpatched shebangs for bash scripts
Date: Fri, 18 Sep 2026 13:19:21 +0000
Message-ID: <564577.r5248210530@nixpkgs.nixlore.dev>
In-Reply-To: <564577@nixpkgs.nixlore.dev>
References: <564577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564577#pullrequestreview-5248210530
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hmm, this is something I should really go fix upstream.

All of those references are because of [an outdated pattern that can be replaced by `#!/usr/bin/env tclsh`](https://wiki.tcl-lang.org/page/exec+magic)

```sh
#!/bin/sh
# -*- tcl -*-
# The next line is executed by /bin/sh, but not tcl \
exec tclsh "$0" ${1+"$@"}
```

Let's merge this PR for now. LGTM

Reviewed-by: fgaz <fgaz@users.noreply.github.com>
