From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aider-chat: ImportError: cannot import name '_imaging' from 'PIL'
Date: Tue, 23 Sep 2025 08:33:28 +0000
Message-ID: <437839.c3322951045@nixpkgs.nixlore.dev>
In-Reply-To: <437839@nixpkgs.nixlore.dev>
References: <437839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437839#issuecomment-3322951045
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason is that aider uses the python that is currently in the shell. The aider derivation uses 3.12 so if you are in a shell with a different python you get this problem. Obviously a (bad) way to fix it is to unset `PYTHONPATH` when running aider as that makes the python you want unavailable for tool use. I'm not sure what a good fix is for this.
