From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paseo: package size and failing daemon command
Date: Sun, 04 Oct 2026 20:06:36 +0000
Message-ID: <570078.c5983895147@nixpkgs.nixlore.dev>
In-Reply-To: <570078@nixpkgs.nixlore.dev>
References: <570078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570078#issuecomment-5983895147
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I applied the fixes you'd already found. Note that I didn't fully test `daemon start` except to see it does indeed start. If you use this, you'll need to do some testing of your own. `daemon start` is a forking daemon, which is likely why `paseo-server` was created as that's a non-forking executable. systemd preferring non-forking.

The node-pty release fix unlinked the build time npm-deps, which aren't needed and are what grew the closure.
