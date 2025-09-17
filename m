From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sbcl.withPackages: error from all standard methods to change ASDF search path
Date: Wed, 17 Sep 2025 18:01:10 +0000
Message-ID: <441912.c3304039984@nixpkgs.nixlore.dev>
In-Reply-To: <441912@nixpkgs.nixlore.dev>
References: <441912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441912#issuecomment-3304039984
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,

Aha... the problem occurs when user's env var contains the `:` "inherited configuration" marker.

Maybe it's time to isolate our stuff into NIX_CL_SOURCE_REGISTRY, etc.

So:

```
$ CL_SOURCE_REGISTRY=/tmp/foo:/tmp/bar sbcl # OK
$ CL_SOURCE_REGISTRY=/tmp/foo:/tmp/bar: sbcl # ka-boom
```
