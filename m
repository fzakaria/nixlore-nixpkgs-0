From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: fix CJK fonts by default
Date: Sun, 15 Feb 2026 01:20:02 +0000
Message-ID: <490243.c3902973675@nixpkgs.nixlore.dev>
In-Reply-To: <490243@nixpkgs.nixlore.dev>
References: <490243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490243#issuecomment-3902973675
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This problem seems wider than Chrome alone, at least affecting Electron as well. 

I just tested on Debian. This is an upstream issue: installing from the Google-provided .deb causes the same CJK loading issues. Possibly it's https://issues.chromium.org/issues/392837093, maybe https://issues.chromium.org/issues/41495702, maybe it hasn't yet been reported upstream. Flathub seems to have similar issues too.

We can mitigate this on a per-package basis, as shown by this PR, but there is not a fix that we can do across all packages. That would require an upstream fix (and plenty of time for it to propagate.)
