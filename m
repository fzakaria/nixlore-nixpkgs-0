From: "ohorsey" <ohorsey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs/tmux: fix newSession option
Date: Wed, 15 Jul 2026 19:59:35 +0000
Message-ID: <542324.c4984755369@nixpkgs.nixlore.dev>
In-Reply-To: <542324@nixpkgs.nixlore.dev>
References: <542324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542324#issuecomment-4984755369
X-GitHub-Login: ohorsey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NP!  I just got tired of tmux constantly spawning extraneous sessions.  My core issue is that as it stands newSession doesn't do what the current description says.  It never appends to any session, it just keeps iterating upwards.

My optimal outcome is entering 'tmux' attaches to any current local tmux session, starting a new one if there aren't any available.

Can you confirm that ~/.config/tmux/tmux.conf only contains one line starting with 'new-session', and that line terminates after "new-session -A", prior to opening a new terminal window and running 'tmux' ?
