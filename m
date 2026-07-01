From: "nkalupahana" <nkalupahana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fastlane: fails to launch on aarch64-darwin
Date: Wed, 01 Jul 2026 16:52:25 +0000
Message-ID: <534404.c4857945414@nixpkgs.nixlore.dev>
In-Reply-To: <534404@nixpkgs.nixlore.dev>
References: <534404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534404#issuecomment-4857945414
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very strange...

Unfortunately `--ignore-env` / `nix run` produce the same error for me:
```
nisala@Nisalas-MacBook-Pro-7 ~ % nix run github:NixOS/nixpkgs/nixos-26.05#fastlane -- --help
[⠋] 🚀 /nix/store/y8xkl171l3av8v0q4mxjd5q7bckdxczl-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane/lib/fastlane/cli_tools_distributor.rb:142:in 'Fastlane::CLIToolsDistributor.take_off': uninitialized constant #<Class:Fastlane::CLIToolsDistributor>::UI (NameError)

          UI.error(e.to_s)
          ^^
	from /nix/store/m6jdvii1vjw2ylf9c4a8phwlc8pmijgj-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/bin/fastlane:23:in '<top (required)>'
	from /nix/store/m6jdvii1vjw2ylf9c4a8phwlc8pmijgj-fastlane-2.232.2/bin/.fastlane-wrapped:35:in 'Kernel#load'
	from /nix/store/m6jdvii1vjw2ylf9c4a8phwlc8pmijgj-fastlane-2.232.2/bin/.fastlane-wrapped:35:in '<main>'
/nix/store/y8xkl171l3av8v0q4mxjd5q7bckdxczl-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane/lib/fastlane/cli_tools_distributor.rb:139:in 'Fastlane::CLIToolsDistributor.take_off': uninitialized constant FastlaneCore::UpdateChecker (NameError)

          FastlaneCore::UpdateChecker.show_update_status('fastlane', Fastlane::VERSION)
...
```
