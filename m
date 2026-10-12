From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Mon, 12 Oct 2026 06:35:24 +0000
Message-ID: <569784.c6119072032@nixpkgs.nixlore.dev>
In-Reply-To: <569784@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#issuecomment-6119072032
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue appears to be that Headroom on Darwin re-exec's Python to get a more efficient malloc, merged in https://github.com/headroomlabs-ai/headroom/pull/2879.

On Linux this path is never taken so the binary executes normally. On Darwin, the re-exec fails due to `$out` remaining literal in the wrapper script, which I think was due to a missing `${placeholder "out"}`.

I'm testing a fix now.
