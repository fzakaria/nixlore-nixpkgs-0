From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Fri, 16 Oct 2026 23:35:54 +0000
Message-ID: <569784.c6226690838@nixpkgs.nixlore.dev>
In-Reply-To: <569784@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#issuecomment-6226690838
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR rebased & updated to 0.41.0.

- Tested the new build on Linux, will test on Darwin when the build completes
- This new version requires an additional patch to restore a module vs. exported name collision

This name collision apparently doesn't happen in Python 3.12, which is what upstream tests against. There are some efforts upstream to test against Python 3.14, but I'm not sure about the progress.

The targeted Pytest fixture patch allows tests to pass. The runtime issue is still present, but is import-order dependent, and as long as the normal `headroom` CLI doesn't trigger the "wrong" import order, it seems to be working fine.
