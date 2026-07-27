From: "ETCaton" <ETCaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sage
Date: Mon, 27 Jul 2026 00:33:14 +0000
Message-ID: <546123.c5086170851@nixpkgs.nixlore.dev>
In-Reply-To: <546123@nixpkgs.nixlore.dev>
References: <546123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546123#issuecomment-5086170851
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done a little investigation into this but this seems like a potentially really invasive change to the current package definition. The best I can sort out is that `NTL_THREADS` needs to be off like in upstream for at least Darwin, and we need to make sure `singular` and `flint` are located/loaded as it expects, but I am low-confidence that's the only issue.

Edit: At least one docstring seems to expect it's interrupted(?) not sure
