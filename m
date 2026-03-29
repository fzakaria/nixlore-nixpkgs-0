From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: fix potential build-time buffer overflow
Date: Sun, 29 Mar 2026 12:24:22 +0000
Message-ID: <504664.c4150061886@nixpkgs.nixlore.dev>
In-Reply-To: <504664@nixpkgs.nixlore.dev>
References: <504664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504664#issuecomment-4150061886
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure anything was ever being truncated — it's a big buffer and the buffer size calculation doesn't look very precise (although I don't totally understand what this thing is doing).  fortify-headers catches it based on the mismatch between the given size and the allocation size, not only when an actual buffer overflow happens.  It's also about converting an old build artefact, so seems unlikely to affect us in Nixpkgs anyway.
