From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] percona-toolkit: 3.7.1 -> 3.7.1-4, fix hash mismatch
Date: Mon, 14 Sep 2026 13:59:39 +0000
Message-ID: <563218.c5665172905@nixpkgs.nixlore.dev>
In-Reply-To: <563218@nixpkgs.nixlore.dev>
References: <563218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563218#issuecomment-5665172905
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that `leaveDotGit = true;` without later extracting the necessary git revision data and cleaning up the rest is discouraged. Over multiple releases the .git serialisation format is not guaranteed to be stable, introducing potential impurities. Changes in the repo itself can also introduce side-effect impurities.

I did not feel like diving deep into the build system right now, to figure out *which* parts require .git to be present. Leaving this for the next time a failure occurs, for the near future we should be fine.
