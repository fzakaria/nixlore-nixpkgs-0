From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neo4j_4: init at 4.4.46
Date: Fri, 28 Nov 2025 19:28:10 +0000
Message-ID: <465533.c3590197680@nixpkgs.nixlore.dev>
In-Reply-To: <465533@nixpkgs.nixlore.dev>
References: <465533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465533#issuecomment-3590197680
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@42LoCo42 Could you please set `NEO4J_HOME` to a “sane” (I'm not sure if `/run/user/$UID/` is really a good place as it is reset at every reboot, maybe users would expect the default path to be XDG compliant like : `~/.config/neo4j/`) default value, maybe `/run/user/$UID` or maybe ?

Or maybe an improvement should be that instead of crashing neo4j, a patch/or check in the binary wrapper of neo4j be made so that we can tell the user at the beginning no variable is defined. Enforce that `NEO4J_HOME` is defined or show a warning and abort running the binary as it will crash (feeling like an error with a stack trace).

But this isn't the goal of this PR right now, I'm just thinking out loud, I should probably attempt to work/implement the above improvement

EDIT : I checked on Ubuntu and Debian this default (NEO4J_HOME) set at install time is : `/var/lib/neo4j/`
