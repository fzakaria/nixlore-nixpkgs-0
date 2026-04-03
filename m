From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.transformers-rb: init at 0.1.7
Date: Fri, 03 Apr 2026 02:43:40 +0000
Message-ID: <505779.c4181498553@nixpkgs.nixlore.dev>
In-Reply-To: <505779@nixpkgs.nixlore.dev>
References: <505779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505779#issuecomment-4181498553
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greetings @laurentS 

`rubyPackages` are generally used for temporary and adhoc envoronments, and thats why it usually has only very common gems

usually projects use own `Gemfile`, `Gemfile.lock` and `bundix` to generate gems.nix with specific versions for their project

`gemConfig` contains code that generally applies to many versions of same gem, and therefore can not contain things like cargo vendor hash that is for a specific version of a gem. This PR introduces a few of those.

I would recommend to descope this PR just to changes that are common to other versions of gems, and in your own project  ( or other package that will use those ) you can override `gemConfig` with cargo vendors for specific versions.

This also means that you don't need to update all other packages, or add them to `Gemfile`, which is used to generate `rubyPackages`

you can read more https://nixos.org/manual/nixpkgs/unstable/#sec-language-ruby
