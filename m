From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: support empty-string values via `lib.kernel.freeform ""`
Date: Mon, 01 Jun 2026 05:23:22 +0000
Message-ID: <517382.c4589782529@nixpkgs.nixlore.dev>
In-Reply-To: <517382@nixpkgs.nixlore.dev>
References: <517382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517382#issuecomment-4589782529
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Ah, I think I know what's happening. The error says `-v8`, not the sentinel, so `make config` kept the defconfig's existing `CONFIG_LOCALVERSION="-v8"` and ignored our sentinel answer. Its doing that for any string that already has a non-empty default, which leaves nothing for the strip pass to remove.

I think I'll have to go back to a solution like the first one that rewrites the `.config` entries directly instead of trusting `make config` to carry the sentinel through.
