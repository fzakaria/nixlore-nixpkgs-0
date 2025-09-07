From: "micartey" <micartey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitlab: cannot change config after initial installation
Date: Sun, 07 Sep 2025 11:25:47 +0000
Message-ID: <439089.c3263705721@nixpkgs.nixlore.dev>
In-Reply-To: <439089@nixpkgs.nixlore.dev>
References: <439089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439089#issuecomment-3263705721
X-GitHub-Login: micartey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I was able to "fix" it by removing the file I posted above and deleted 3 folders. My suspicion is that the `statePath` above is not correctly used, as deleting it will populate it with the initial config. There seems to be another directory (probably `/var/gitlab`) which sets the state and when using the state path option it doesn't actually stores the state there - just mirrors. But it might use the `statePath` to set the changes, which then get overwritten.
