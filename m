From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btop: colour theme resets when older btop is deleted
Date: Mon, 10 Nov 2025 21:28:48 +0000
Message-ID: <460344.c3513964033@nixpkgs.nixlore.dev>
In-Reply-To: <460344@nixpkgs.nixlore.dev>
References: <460344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460344#issuecomment-3513964033
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems the problem is the canonicalisation happening in determining the `theme_dir`:

https://github.com/aristocratos/btop/blob/58a61ce150c31fc4a8b133bcca19c981833275d1/src/btop.cpp#L900

The problem is sort of _has_ to do that because `../share/btop/themes` wouldn't exist if the symlink wasn't followed - plus if they didn't canonicalise it it'd just use cwd. i.e. it seems like the config _needs_ an absolute path.

So I couldn't think of a good patch yet.
