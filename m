From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: 0-nightly-2025-07-27 -> 0-nightly-2025-08-05
Date: Tue, 05 Aug 2025 16:29:29 +0000
Message-ID: <431091.c3155826649@nixpkgs.nixlore.dev>
In-Reply-To: <431091@nixpkgs.nixlore.dev>
References: <431091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431091#issuecomment-3155826649
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does Darwin really evaluate the package attributes in the `runtimeDependencies` attribute? I thought it was only used for Linux?

Oh, I really have no idea about whether `runtimeDependencies` is used on Darwin at all to be honest. If none of those runtime dependencies are needed, we can just ditch them entirely.

As it's written _Today_ they definitely get evaluated on Darwin, even if they're not actually used: they will get passed to `mkDerivation` which will evaluate them and set them as env vars to the builder.

I don't know how to test if the openh265 thing actually does anything on Darwin, but I'd be okay just ditching _all_ runtime dependencies outside of Linux.
