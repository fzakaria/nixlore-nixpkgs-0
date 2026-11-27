From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/run0: persistentAuth does not seem to work
Date: Fri, 27 Nov 2026 18:07:02 +0000
Message-ID: <594271.c7225142047@nixpkgs.nixlore.dev>
In-Reply-To: <594271@nixpkgs.nixlore.dev>
References: <594271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594271#issuecomment-7225142047
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm. i can't eval your flake as it doesn't automatically fetch its tack inputs. i can reproduce your example though. my guess would be its a race condition between polkit remembering that session and the new request comming in (just a guess, i have no concrete proof of this). if i introduce a `sleep 0.1` in between the run0 calls it works.
