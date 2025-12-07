From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] travis: 1.9.1 -> 1.14.0; regenerate lockfile
Date: Sun, 07 Dec 2025 22:17:38 +0000
Message-ID: <467319.c3623584020@nixpkgs.nixlore.dev>
In-Reply-To: <467319@nixpkgs.nixlore.dev>
References: <467319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467319#issuecomment-3623584020
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to crash on start:
```
$ ./results/travis-x86_64-linux/bin/travis --version
Source locally installed gems is ignoring #<Bundler::StubSpecification name=rbs version=3.4.0 platform=ruby> because it is missing extensions
Source locally installed gems is ignoring #<Bundler::StubSpecification name=racc version=1.7.3 platform=ruby> because it is missing extensions
Source locally installed gems is ignoring #<Bundler::StubSpecification name=debug version=1.9.2 platform=ruby> because it is missing extensions
/nix/store/l4ksh9h3278v5grh0vc9b1h7jc29p4rv-ruby-3.3.10/lib/ruby/3.3.0/bundled_gems.rb:69:in `require': uninitialized constant JSON::Fragment (NameError)

        kernel_class.send(:no_warning_require, name)
                    ^^^^^
	from /nix/store/l4ksh9h3278v5grh0vc9b1h7jc29p4rv-ruby-3.3.10/lib/ruby/3.3.0/bundled_gems.rb:69:in `block (2 levels) in replace_require'
	from /nix/store/wv35zxdb1pvvnks32nrs0lal667r7bqg-ruby3.3-json_pure-2.6.3/lib/ruby/gems/3.3.0/gems/json_pure-2.6.3/lib/json/ext.rb:8:in `<module:Ext>'
	from /nix/store/wv35zxdb1pvvnks32nrs0lal667r7bqg-ruby3.3-json_pure-2.6.3/lib/ruby/gems/3.3.0/gems/json_pure-2.6.3/lib/json/ext.rb:6:in `<module:JSON>'
	from /nix/store/wv35zxdb1pvvnks32nrs0lal667r7bqg-ruby3.3-json_pure-2.6.3/lib/ruby/gems/3.3.0/gems/json_pure-2.6.3/lib/json/ext.rb:3:in `<top (required)>'
	from /nix/store/l4ksh9h3278v5grh0vc9b1h7jc29p4rv-ruby-3.3.10/lib/ruby/3.3.0/bundled_gems.rb:69:in `require'
	from /nix/store/l4ksh9h3278v5grh0vc9b1h7jc29p4rv-ruby-3.3.10/lib/ruby/3.3.0/bundled_gems.rb:69:in `block (2 levels) in replace_require'
	from /nix/store/wv35zxdb1pvvnks32nrs0lal667r7bqg-ruby3.3-json_pure-2.6.3/lib/ruby/gems/3.3.0/gems/json_pure-2.6.3/lib/json.rb:579:in `<module:JSON>'
	from /nix/store/wv35zxdb1pvvnks32nrs0lal667r7bqg-ruby3.3-json_pure-2.6.3/lib/ruby/gems/3.3.0/gems/json_pure-2.6.3/lib/json.rb:575:in `<top (required)>'
	from /nix/store/l4ksh9h3278v5grh0vc9b1h7jc29p4rv-ruby-3.3.10/lib/ruby/3.3.0/bundled_gems.rb:69:in `require'
	from /nix/store/l4ksh9h3278v5grh0vc9b1h7jc29p4rv-ruby-3.3.10/lib/ruby/3.3.0/bundled_gems.rb:69:in `block (2 levels) in replace_require'
	from /nix/store/2s1xjv7qnncrq32f2y835vxjmxlr2la4-ruby3.3-faraday-2.7.12/lib/ruby/gems/3.3.0/gems/faraday-2.7.12/lib/faraday/request/json.rb:3:in `<top (required)>'
	from /nix/store/l4ksh9h3278v5grh0vc9b1h7jc29p4rv-ruby-3.3.10/lib/ruby/3.3.0/bundled_gems.rb:69:in `require'
	from /nix/store/l4ksh9h3278v5grh0vc9b1h7jc29p4rv-ruby-3.3.10/lib/ruby/3.3.0/bundled_gems.rb:69:in `block (2 levels) in replace_require'
	from /nix/store/2s1xjv7qnncrq32f2y835vxjmxlr2la4-ruby3.3-faraday-2.7.12/lib/ruby/gems/3.3.0/gems/faraday-2.7.12/lib/faraday/request.rb:138:in `<top (required)>'
	from /nix/store/l4ksh9h3278v5grh0vc9b1h7jc29p4rv-ruby-3.3.10/lib/ruby/3.3.0/bundled_gems.rb:69:in `require'
	from /nix/store/l4ksh9h3278v5grh0vc9b1h7jc29p4rv-ruby-3.3.10/lib/ruby/3.3.0/bundled_gems.rb:69:in `block (2 levels) in replace_require'
	from /nix/store/2s1xjv7qnncrq32f2y835vxjmxlr2la4-ruby3.3-faraday-2.7.12/lib/ruby/gems/3.3.0/gems/faraday-2.7.12/lib/faraday.rb:18:in `<top (required)>'
	from /nix/store/l4ksh9h3278v5grh0vc9b1h7jc29p4rv-ruby-3.3.10/lib/ruby/3.3.0/bundled_gems.rb:69:in `require'
	from /nix/store/l4ksh9h3278v5grh0vc9b1h7jc29p4rv-ruby-3.3.10/lib/ruby/3.3.0/bundled_gems.rb:69:in `block (2 levels) in replace_require'
	from /nix/store/ha96j86091vy7z6ji0ffbxsj4qq1ziqg-ruby3.3-travis-1.14.0/lib/ruby/gems/3.3.0/gems/travis-1.14.0/lib/travis/client/session.rb:6:in `<top (required)>'
	from /nix/store/l4ksh9h3278v5grh0vc9b1h7jc29p4rv-ruby-3.3.10/lib/ruby/3.3.0/bundled_gems.rb:69:in `require'
	from /nix/store/l4ksh9h3278v5grh0vc9b1h7jc29p4rv-ruby-3.3.10/lib/ruby/3.3.0/bundled_gems.rb:69:in `block (2 levels) in replace_require'
	from /nix/store/ha96j86091vy7z6ji0ffbxsj4qq1ziqg-ruby3.3-travis-1.14.0/lib/ruby/gems/3.3.0/gems/travis-1.14.0/lib/travis/client.rb:9:in `<top (required)>'
	from /nix/store/l4ksh9h3278v5grh0vc9b1h7jc29p4rv-ruby-3.3.10/lib/ruby/3.3.0/bundled_gems.rb:69:in `require'
	from /nix/store/l4ksh9h3278v5grh0vc9b1h7jc29p4rv-ruby-3.3.10/lib/ruby/3.3.0/bundled_gems.rb:69:in `block (2 levels) in replace_require'
	from /nix/store/ha96j86091vy7z6ji0ffbxsj4qq1ziqg-ruby3.3-travis-1.14.0/lib/ruby/gems/3.3.0/gems/travis-1.14.0/lib/travis/cli.rb:4:in `<top (required)>'
	from /nix/store/l4ksh9h3278v5grh0vc9b1h7jc29p4rv-ruby-3.3.10/lib/ruby/3.3.0/bundled_gems.rb:69:in `require'
	from /nix/store/l4ksh9h3278v5grh0vc9b1h7jc29p4rv-ruby-3.3.10/lib/ruby/3.3.0/bundled_gems.rb:69:in `block (2 levels) in replace_require'
	from /nix/store/r52350a6ixypx2jc355h9f5zhmks3p66-travis-1.14.0/lib/ruby/gems/3.3.0/gems/travis-1.14.0/bin/travis:9:in `<top (required)>'
	from ./results/travis-x86_64-linux/bin/travis:35:in `load'
	from ./results/travis-x86_64-linux/bin/travis:35:in `<main>'

```
