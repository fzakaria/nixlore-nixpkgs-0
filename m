From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goredo: 2.6.0 -> 2.10.0, modernize, update homepage and source URL
Date: Sun, 27 Sep 2026 05:20:38 +0000
Message-ID: <527897.c5852940851@nixpkgs.nixlore.dev>
In-Reply-To: <527897@nixpkgs.nixlore.dev>
References: <527897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527897#issuecomment-5852940851
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```sh
>     # Patch generated perl script by hand as patchShebangs is not available during test execution
>     sed -i 's,/usr/bin/env perl,${lib.getExe perl},' t/goredo-executable-rel.t
> ```

nah, `patchShebangs` wouldn't work because in the test it's not a top line, and the file is generated when the test is executed, so `substituteInPlace` it is
