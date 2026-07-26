From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn-container: fix build
Date: Sun, 26 Jul 2026 07:05:06 +0000
Message-ID: <545722.c5082471403@nixpkgs.nixlore.dev>
In-Reply-To: <545722@nixpkgs.nixlore.dev>
References: <545722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545722#issuecomment-5082471403
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me it looks like the original issue was that if you don't flush immediately, you don't flush at all since right after the print() the process execs.

If this was broken at this stage, I'd expect to have all nspawn tests failing which isn't the case.
