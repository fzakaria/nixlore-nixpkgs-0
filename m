From: "lunar-seal" <lunar-seal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.7.7 -> 5.0.0
Date: Sat, 05 Dec 2026 10:08:37 +0000
Message-ID: <593697.c7436230598@nixpkgs.nixlore.dev>
In-Reply-To: <593697@nixpkgs.nixlore.dev>
References: <593697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593697#issuecomment-7436230598
X-GitHub-Login: lunar-seal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something that will come up in the future:
Mastodon does not set a range of ruby versions anymore.
When nixpkgs bumps the ruby version to 4.0.11, mastodon will fail to build.

I did a quick test with ruby 4.0.9 here https://github.com/lunar-seal/nixpkgs/tree/test/mastodon-ruby-patch-mismatch which will produce
> /nix/store/jnpplsdcyzsqnv0mlmpc2s1g0s7y74i6-bundler-2.7.2/lib/ruby/gems/4.0.0/gems/bundler-2.7.2/lib/bundler/definition.rb:491:in 'Bundler::Definition#validate_ruby!': Your Ruby version is 4.0.9, but your Gemfile specified 4.0.10 (Bundler::RubyVersionMismatch)

An option is to rewrite the Gemfile to allow different patchlevels of the ruby version again.
That would deviate from tested upstream mastodon, but getting security fixes for ruby quickly is worth that.
