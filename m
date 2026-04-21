From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] types.attrList: init
Date: Tue, 21 Apr 2026 08:20:13 +0000
Message-ID: <510698.c4286987515@nixpkgs.nixlore.dev>
In-Reply-To: <510698@nixpkgs.nixlore.dev>
References: <510698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510698#issuecomment-4286987515
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, the `asAttrs = true` use case shifts the tradeoff so that these options are easier to use for end users, at a small cost to the implementation of the built-in module.

Having to retrieve the unadulterated list through `options.args.valueMeta.attrListValue` is a bit heavy, but in its default configuration (`asAttrs ? false`), that value is simply available in `config`, e.g. `config.args` if you were to adjust the example. (But then users can't retrieve values as easily, having to dig through the list or recombine it themselves.)

For a module that goes into the package modules concept, the tradeoff as presented in `example.nix` seems optimal for users, because the `valueMeta` detail is hidden from them. Both options will be documented.
