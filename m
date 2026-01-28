From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/n8n: add custom nodes option
Date: Wed, 28 Jan 2026 23:33:59 +0000
Message-ID: <484577.r3719601909@nixpkgs.nixlore.dev>
In-Reply-To: <484577@nixpkgs.nixlore.dev>
References: <484577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484577#pullrequestreview-3719601909
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

> I wonder if the custom node packages should be built in the n8n directory rather than their own?

It should go separate directories, so the current one is good. Later we may move it into something like a [package set](https://github.com/NixOS/nixpkgs/pull/483432), but currently this is the best solution as otherwise you'd need to do `callPackage ../by-name/n8/n8n/xyz-plugin.nix { }` in `all-packages.nix` which is an anti-pattern.

I briefly tested it, I see the carbone node in the web app.
