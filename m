From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maubot: build frontend from source
Date: Thu, 08 Oct 2026 21:17:54 +0000
Message-ID: <568061.c6069234611@nixpkgs.nixlore.dev>
In-Reply-To: <568061@nixpkgs.nixlore.dev>
References: <568061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568061#issuecomment-6069234611
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it is working successfully for me.

However, for more than anecdotal evidence, the docs say:

> follow_symlinks ([bool](https://docs.python.org/3/builtins/functions.html#bool)) – flag for allowing to follow symlinks that lead outside the static root directory, by default it’s not allowed and HTTP/404 will be returned on access. Enabling follow_symlinks can be a security risk, and may lead to a directory transversal attack. You do NOT need this option to follow symlinks which point to somewhere else within the static directory, this option is only used to break out of the security sandbox. Enabling this option is highly discouraged, and only expected to be used for edge cases in a local development setting where remote users do not have access to the server.

"symlinks that lead outside the static root directory" sounds like the static root directory itself is not affected and from what I can tell from [the code](https://github.com/aio-libs/aiohttp/blob/v3.14.4/aiohttp/web_urldispatcher.py#L674-L680) it should work, it's just making sure all paths are relative to whatever was passed as the root directory.
