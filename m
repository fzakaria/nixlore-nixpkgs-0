From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencsg: fix runtime loading of libGL
Date: Tue, 01 Dec 2026 09:42:08 +0000
Message-ID: <595136.c7307080517@nixpkgs.nixlore.dev>
In-Reply-To: <595136@nixpkgs.nixlore.dev>
References: <595136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595136#issuecomment-7307080517
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that on bcachefs a different error code is returned than the test or FS API relies

checked back with upstream, and apparently it's not a *different* error code, but no error at all, because bcachefs has a higher limit for filename length:

> it's not a different error code so much as no error: bcachefs allows file names up to 512 bytes (statfs reports f_namelen = 512), so a 300 character name is a legal name there and the create just succeeds - the test is assuming the usual 255 (NAME_MAX). so the test's premise doesn't hold on bcachefs rather than bcachefs misreporting; a portable version would check `pathconf(_PC_NAME_MAX)/statfs f_namelen`, or use a name longer than 512

maybe we should just disable this test, but agreed that that's not in scope for this fix.
