From: "voidlily" <voidlily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: change recursive permissions from +w to +rwX
Date: Sun, 23 Aug 2026 01:18:31 +0000
Message-ID: <555543.c5383550419@nixpkgs.nixlore.dev>
In-Reply-To: <555543@nixpkgs.nixlore.dev>
References: <555543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555543#issuecomment-5383550419
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure exactly how this affects the FOD, my main motivation here was that we had already been handling cases where files weren't writable, and the case I found (and wrote up in more detail in https://github.com/NixOS/nixpkgs/issues/555542), was an extension of the case from https://github.com/NixOS/nixpkgs/issues/136030, but this time the permissions of all the files in the archive were 000 this time.

Depending on what zip files you work with, it could be weirdly infeasible to go to someone and be like "hey your zip file is weird", so I was thinking at the very least we should try to handle these edge cases somehow?
