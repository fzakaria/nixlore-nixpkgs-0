From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.transformers-rb: init at 0.1.7
Date: Mon, 13 Apr 2026 20:31:59 +0000
Message-ID: <505779.c4239432524@nixpkgs.nixlore.dev>
In-Reply-To: <505779@nixpkgs.nixlore.dev>
References: <505779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505779#issuecomment-4239432524
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you @kirillrdy for your comments.
> 
> I have a few questions to better understand your points above:
> 
> > `gemConfig` contains code that generally applies to many versions of same gem, and therefore can not contain things like cargo vendor hash that is for a specific version of a gem. This PR introduces a few of those.
> 
> In the `gem-config/default.nix` file, I see hashes like in the definition for `grpc` or `pg_query`. Those are not for cargo dependencies but for patches, but is there a fundamental difference between them? (I guess the patches probably apply to multiple versions of the gem, or not?)
> 
> I added the `tokenizers` gem, which has a rust compiled component, specified by a hash. The equivalent [python package](pkgs/development/python-modules/tokenizers/default.nix) relies on the same logic. Are there different policies between the python and ruby ecosystems in nixpkgs?
> 
> I've not found a way to remove the version specific parts in my code yet, but I will try for a bit longer.

if you look at `grpc` and `pg_query` those patches are guarded by checks for specific version or version range. for tokenizers gem, if we were to add it, to gemConfig, we would need to do the same. 

`pythonPackages` versions are locked by `nixpkgs` commit, they are not shared like `gemConfig` is

how were you intending to consume `tokenizers` ?  most projects should be using `bundix`, `rubyPackages` are means to simpler/temp setups
