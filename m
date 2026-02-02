From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken-escape-string
Date: Mon, 02 Feb 2026 12:21:34 +0000
Message-ID: <485828.c3834801946@nixpkgs.nixlore.dev>
In-Reply-To: <485828@nixpkgs.nixlore.dev>
References: <485828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485828#issuecomment-3834801946
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"escape any character" is not a useful semantic (*what* is being escaped to *what*?) and is deprecated. Only the well-defined escapes like `''\n` will remain. I'd like to introduce new escape sequences for stuff like `''\xXX` or `\uXXXX` in the future, but that would be a breaking change as of now. (We could be having these new escapes *today* already if the thing we are deprecating rn had not been introduced in the first place back then.)
