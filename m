From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccls: 0.20241108 -> 0.20250815.1, modernize
Date: Thu, 19 Feb 2026 09:47:16 +0000
Message-ID: <460270.c3926001456@nixpkgs.nixlore.dev>
In-Reply-To: <460270@nixpkgs.nixlore.dev>
References: <460270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460270#issuecomment-3926001456
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might have messed up the directory detection logic.

Sure, it works when you run it straight from the result directory, but it doesn't work through symlinks, because `BASH_SOURCE` detects the symlink's location instead of the real path, so it can't find the wrapper.

I think we should revert to using `@out@` (we can just do `--replace-fail @out@ "$out"`)
