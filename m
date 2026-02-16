From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zfs: Periodic hangs due to cachefile write failures with read-only /etc
Date: Mon, 16 Feb 2026 00:37:53 +0000
Message-ID: <490829.c3905811507@nixpkgs.nixlore.dev>
In-Reply-To: <490829@nixpkgs.nixlore.dev>
References: <490829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490829#issuecomment-3905811507
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry I’m wrong and you’re right. That’s definitely non-trivial to just apply in config. 

I suspect it may be difficult to detect RO /etc at eval/build time. Though I agree some automatic detection would be nice. If there’s a good way to do so, would it make more sense to still persist this file but in a different writable directory? 

I’ve never worked with this flag but if we want a simple global option maybe `boot.zfs.import.cachefile` ? I know this doesn’t match the current options but we’re to the point where structure would be nice, and we can rename them. I could also see adding this to `pools` for per pool calls. Thoughts?
