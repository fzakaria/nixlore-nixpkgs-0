From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torcs: make it build on hydra, clean up derivation
Date: Thu, 05 Feb 2026 14:16:16 +0000
Message-ID: <487209.c3853961645@nixpkgs.nixlore.dev>
In-Reply-To: <487209@nixpkgs.nixlore.dev>
References: <487209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487209#issuecomment-3853961645
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I got it working, just had to add `export` target be ran by Make. 

Pretty sure we need to expose the no data derivation as a top level package so that it gets picked up by hydra to be built. One thing that could be changed is to change `torcs-without-data` -> `torcs-unwrapped`? But it's not really a 'complete' package the way it is, so I went with that name.

EDIT: the `torcs-without-data` package is 38 MiB
