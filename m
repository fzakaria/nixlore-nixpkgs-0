From: "voidlily" <voidlily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_ruby_&_rubyPackages_3=5F4_=E2=86=92_4=5F0?=
Date: Wed, 12 Aug 2026 21:26:27 +0000
Message-ID: <481938.c5272980731@nixpkgs.nixlore.dev>
In-Reply-To: <481938@nixpkgs.nixlore.dev>
References: <481938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481938#issuecomment-5272980731
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh thanks for pointing out that option, that looks like got it using the bundled rubygems

```
❯ which gem
/nix/store/7pkhplqa9b567kq9rix5xzjw757n7wnx-ruby-4.0.6/bin/gem
❯ gem --version
4.0.16
```

and just for completeness, comparing with the defaults (`rubygemsSupport = true`)

```
❯ which gem
/nix/store/pbcqqy849vimakn6f9z5ch0b2dzivrq7-ruby-4.0.6/bin/gem
❯ gem --version
3.7.2
```

further on i found [rubygems/default.nix](https://github.com/NixOS/nixpkgs/blob/0d725e9bd774588c94c93381d649638421551525/pkgs/development/interpreters/ruby/rubygems/default.nix) but i think there's a situation going on here (is this IFD?) that makes it difficult to override the rubygems version in the rubygems derivation

https://github.com/NixOS/nixpkgs/blob/0d725e9bd774588c94c93381d649638421551525/pkgs/development/interpreters/ruby/default.nix#L39

https://github.com/NixOS/nixpkgs/blob/0d725e9bd774588c94c93381d649638421551525/pkgs/development/interpreters/ruby/rubygems/default.nix#L10
