From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] various: fix ld64 darwin build issues
Date: Wed, 01 Jul 2026 15:48:02 +0000
Message-ID: <537396.r4610688575@nixpkgs.nixlore.dev>
In-Reply-To: <537396@nixpkgs.nixlore.dev>
References: <537396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537396#pullrequestreview-4610688575
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you!

FWIW, `NIX_CFLAGS_LINK` is the more strictly correct flag here if you need to inject things behind the build system’s back; it avoids triggering unused argument warnings which can e.g. cause issues with `-Werror` or feature detection that keys on those warnings. (And of course for many build systems you can pass `LDFLAGS` or similar directly.) But this should be fine for now.

Sorry again about how inadvisable that clean‐up turned out to be… I have a feeling that downstream users’ builds are going to be impacted by this issue until the next cycle 😔

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
