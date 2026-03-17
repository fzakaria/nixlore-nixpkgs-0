From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: deprecate 'lib.types.types'
Date: Tue, 17 Mar 2026 16:28:47 +0000
Message-ID: <500702.c4076299622@nixpkgs.nixlore.dev>
In-Reply-To: <500702@nixpkgs.nixlore.dev>
References: <500702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500702#issuecomment-4076299622
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems there are roughly 300 files in nixpkgs, that use `with lib.types` some of those with statements are really broad and have another nested `with types` which triggers the warning in the ci. 

Some other files have a `with lib; ` that spans the entire file. Making it almost impossible to find dead references.

I think we should really forbid `with` statements all together. I don't use them in any of my personal projects. Its just a footgun.
