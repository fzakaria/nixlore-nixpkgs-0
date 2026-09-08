From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] yaziPlugins: detect updates by directory; update
Date: Tue, 08 Sep 2026 20:33:41 +0000
Message-ID: <560797.c5591490241@nixpkgs.nixlore.dev>
In-Reply-To: <560797@nixpkgs.nixlore.dev>
References: <560797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560797#issuecomment-5591490241
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I wasn't clear about what I meant. Agreed on the mechanism: the LICENSE change in every directory is why all 17 land on `4dc7f1b`. That is the problem I was describing, though. Only mime-ext (`local.lua`, `remote.lua`) and mount (`cross.lua`, `sudo.lua`) changed Lua. For the other 15, the LICENSE went from symlink to regular file with identical content, and `mkYaziPlugin` replaces it with the root LICENSE anyway, so the built output is unchanged. The old `main.lua` query excluded non-code commits by construction; the directory query does not, and the next repo-wide commit will do this again. 

That said, I can see a desire to not filter and just respect any changes like that for a particular plugin as part of the reason to bump it. I was just being more cautious before about "false updates" that don't actually change the plugin functionality. I tested a patch that  restores that filter while keeping the directory query, but I wasn't sure if we wanted to retain that behavior or not.
