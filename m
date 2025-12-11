From: "sorz" <sorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: prune node_modules
Date: Thu, 11 Dec 2025 01:07:19 +0000
Message-ID: <469568.c3639593140@nixpkgs.nixlore.dev>
In-Reply-To: <469568@nixpkgs.nixlore.dev>
References: <469568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469568#issuecomment-3639593140
X-GitHub-Login: sorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with docker but they seems [create a temporary build layer](https://github.com/mastodon/mastodon/blob/da2b75bdcdeeefd91e03502789fac8b9a4e624c9/Dockerfile#L272) before `yarn` and `assets:precompile`. After that, [selectively copy files](https://github.com/mastodon/mastodon/blob/da2b75bdcdeeefd91e03502789fac8b9a4e624c9/Dockerfile#L363-L376) into the final layer, which dose not include node_modules.

I pull the final docker image and double checked it dose not contains node_modules folder.
