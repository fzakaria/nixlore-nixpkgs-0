From: "satoqz" <satoqz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openbao: declarative plugin does not work well with NixOS
Date: Mon, 22 Jun 2026 13:41:49 +0000
Message-ID: <513847.c4768921771@nixpkgs.nixlore.dev>
In-Reply-To: <513847@nixpkgs.nixlore.dev>
References: <513847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513847#issuecomment-4768921771
X-GitHub-Login: satoqz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenBao maintainer here, came across this issue just now.

Do feel free to raise any suggestions for improvement upstream. The project's reliance on the plugin system is only going to increase, so I'd like to make sure we don't anger administrators by making it too cumbersome to manage these in practice.

For one, I believe that OpenBao only forces a set plugin directory with no symlinks whatsoever because that was the only acceptable design when plugins could only be registered via the API (So you can't execute an arbitrary path from an API call). Config-driven plugins were introduced only later on, post-fork. I think we could technically lift the plugin directory restrictions for config-driven plugins, and just pick from `$PATH` if no directory is set.
