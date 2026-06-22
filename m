From: "nkalupahana" <nkalupahana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fastlane: fails to launch on aarch64-darwin
Date: Mon, 22 Jun 2026 22:05:39 +0000
Message-ID: <534404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534404
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

`fastlane` fails to launch on 26.05, but launches fine in 25.11.

### Steps to reproduce
```
nix shell github:NixOS/nixpkgs/nixos-25.11#fastlane
fastlane --help
```
Works in 25.11, fails in 26.05 (just change the version number in the nix shell command).
```
nisala@Nisalas-MacBook-Pro-7 baseline % nix shell github:NixOS/nixpkgs/nixos-26.05#fastlane         
nisala@Nisalas-MacBook-Pro-7 baseline % fastlane --help
[⠋] 🚀 /nix/store/cr52vdbp31rlfz5l4c347byv2hidr190-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane/lib/fastlane/cli_tools_distributor.rb:142:in 'Fastlane::CLIToolsDistributor.take_off': uninitialized constant #<Class:Fastlane::CLIToolsDistributor>::UI (NameError)

          UI.error(e.to_s)
          ^^
        from /nix/store/sbf95ydaq89gi6qjw9n3y75wbwbl4zhm-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/bin/fastlane:23:in '<top (required)>'
        from /nix/store/sbf95ydaq89gi6qjw9n3y75wbwbl4zhm-fastlane-2.232.2/bin/.fastlane-wrapped:35:in 'Kernel#load'
        from /nix/store/sbf95ydaq89gi6qjw9n3y75wbwbl4zhm-fastlane-2.232.2/bin/.fastlane-wrapped:35:in '<main>'
/nix/store/cr52vdbp31rlfz5l4c347byv2hidr190-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane/lib/fastlane/cli_tools_distributor.rb:139:in 'Fastlane::CLIToolsDistributor.take_off': uninitialized constant FastlaneCore::UpdateChecker (NameError)

          FastlaneCore::UpdateChecker.show_update_status('fastlane', Fastlane::VERSION)
                      ^^^^^^^^^^^^^^^
        from /nix/store/sbf95ydaq89gi6qjw9n3y75wbwbl4zhm-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/bin/fastlane:23:in '<top (required)>'
        from /nix/store/sbf95ydaq89gi6qjw9n3y75wbwbl4zhm-fastlane-2.232.2/bin/.fastlane-wrapped:35:in 'Kernel#load'
        from /nix/store/sbf95ydaq89gi6qjw9n3y75wbwbl4zhm-fastlane-2.232.2/bin/.fastlane-wrapped:35:in '<main>'
/nix/store/638pidjdcs71b8lqzh59pm60p988256n-ruby-3.4.9/lib/ruby/3.4.0/bundled_gems.rb:82:in 'Kernel.require': linked to incompatible /nix/store/gf0wqby6y454ra7inbq0gnchgqqhqcd4-ruby-3.4.8/lib/libruby-3.4.8.dylib - /Users/nisala/.local/share/gem/ruby/3.4.0/gems/json-2.19.3/lib/json/ext/parser.bundle (LoadError)
        from /nix/store/638pidjdcs71b8lqzh59pm60p988256n-ruby-3.4.9/lib/ruby/3.4.0/bundled_gems.rb:82:in 'block (2 levels) in Kernel#replace_require'
        from /Users/nisala/.local/share/gem/ruby/3.4.0/gems/json-2.19.3/lib/json/ext.rb:31:in '<module:Ext>'
        from /Users/nisala/.local/share/gem/ruby/3.4.0/gems/json-2.19.3/lib/json/ext.rb:8:in '<module:JSON>'
        from /Users/nisala/.local/share/gem/ruby/3.4.0/gems/json-2.19.3/lib/json/ext.rb:5:in '<top (required)>'
        from /nix/store/638pidjdcs71b8lqzh59pm60p988256n-ruby-3.4.9/lib/ruby/3.4.0/bundled_gems.rb:82:in 'Kernel.require'
        from /nix/store/638pidjdcs71b8lqzh59pm60p988256n-ruby-3.4.9/lib/ruby/3.4.0/bundled_gems.rb:82:in 'block (2 levels) in Kernel#replace_require'
        from /Users/nisala/.local/share/gem/ruby/3.4.0/gems/json-2.19.3/lib/json.rb:674:in '<module:JSON>'
        from /Users/nisala/.local/share/gem/ruby/3.4.0/gems/json-2.19.3/lib/json.rb:672:in '<top (required)>'
        from /nix/store/638pidjdcs71b8lqzh59pm60p988256n-ruby-3.4.9/lib/ruby/3.4.0/bundled_gems.rb:82:in 'Kernel.require'
        from /nix/store/638pidjdcs71b8lqzh59pm60p988256n-ruby-3.4.9/lib/ruby/3.4.0/bundled_gems.rb:82:in 'block (2 levels) in Kernel#replace_require'
        from /nix/store/cr52vdbp31rlfz5l4c347byv2hidr190-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane_core/lib/fastlane_core/analytics/analytics_ingester_client.rb:3:in '<top (required)>'
        from /nix/store/cr52vdbp31rlfz5l4c347byv2hidr190-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane_core/lib/fastlane_core/analytics/analytics_session.rb:1:in 'Kernel#require_relative'
        from /nix/store/cr52vdbp31rlfz5l4c347byv2hidr190-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane_core/lib/fastlane_core/analytics/analytics_session.rb:1:in '<top (required)>'
        from /nix/store/cr52vdbp31rlfz5l4c347byv2hidr190-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane_core/lib/fastlane_core/module.rb:3:in 'Kernel#require_relative'
        from /nix/store/cr52vdbp31rlfz5l4c347byv2hidr190-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane_core/lib/fastlane_core/module.rb:3:in '<top (required)>'
        from /nix/store/cr52vdbp31rlfz5l4c347byv2hidr190-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane_core/lib/fastlane_core/configuration/config_item.rb:4:in 'Kernel#require_relative'
        from /nix/store/cr52vdbp31rlfz5l4c347byv2hidr190-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane_core/lib/fastlane_core/configuration/config_item.rb:4:in '<top (required)>'
        from /nix/store/cr52vdbp31rlfz5l4c347byv2hidr190-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane_core/lib/fastlane_core/configuration/configuration.rb:3:in 'Kernel#require_relative'
        from /nix/store/cr52vdbp31rlfz5l4c347byv2hidr190-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane_core/lib/fastlane_core/configuration/configuration.rb:3:in '<top (required)>'
        from /nix/store/cr52vdbp31rlfz5l4c347byv2hidr190-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane_core/lib/fastlane_core/android_package_name_guesser.rb:3:in 'Kernel#require_relative'
        from /nix/store/cr52vdbp31rlfz5l4c347byv2hidr190-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane_core/lib/fastlane_core/android_package_name_guesser.rb:3:in '<top (required)>'
        from /nix/store/cr52vdbp31rlfz5l4c347byv2hidr190-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane_core/lib/fastlane_core/analytics/app_identifier_guesser.rb:1:in 'Kernel#require_relative'
        from /nix/store/cr52vdbp31rlfz5l4c347byv2hidr190-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane_core/lib/fastlane_core/analytics/app_identifier_guesser.rb:1:in '<top (required)>'
        from /nix/store/cr52vdbp31rlfz5l4c347byv2hidr190-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane_core/lib/fastlane_core/analytics/action_completion_context.rb:1:in 'Kernel#require_relative'
        from /nix/store/cr52vdbp31rlfz5l4c347byv2hidr190-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane_core/lib/fastlane_core/analytics/action_completion_context.rb:1:in '<top (required)>'
        from /nix/store/cr52vdbp31rlfz5l4c347byv2hidr190-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane_core/lib/fastlane_core.rb:6:in 'Kernel#require_relative'
        from /nix/store/cr52vdbp31rlfz5l4c347byv2hidr190-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane_core/lib/fastlane_core.rb:6:in '<top (required)>'
        from /nix/store/638pidjdcs71b8lqzh59pm60p988256n-ruby-3.4.9/lib/ruby/3.4.0/bundled_gems.rb:82:in 'Kernel.require'
        from /nix/store/638pidjdcs71b8lqzh59pm60p988256n-ruby-3.4.9/lib/ruby/3.4.0/bundled_gems.rb:82:in 'block (2 levels) in Kernel#replace_require'
        from /nix/store/cr52vdbp31rlfz5l4c347byv2hidr190-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane/lib/fastlane.rb:1:in '<top (required)>'
        from /nix/store/638pidjdcs71b8lqzh59pm60p988256n-ruby-3.4.9/lib/ruby/3.4.0/bundled_gems.rb:82:in 'Kernel.require'
        from /nix/store/638pidjdcs71b8lqzh59pm60p988256n-ruby-3.4.9/lib/ruby/3.4.0/bundled_gems.rb:82:in 'block (2 levels) in Kernel#replace_require'
        from /nix/store/cr52vdbp31rlfz5l4c347byv2hidr190-ruby3.4-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/fastlane/lib/fastlane/cli_tools_distributor.rb:41:in 'Fastlane::CLIToolsDistributor.take_off'
        from /nix/store/sbf95ydaq89gi6qjw9n3y75wbwbl4zhm-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/bin/fastlane:23:in '<top (required)>'
        from /nix/store/sbf95ydaq89gi6qjw9n3y75wbwbl4zhm-fastlane-2.232.2/bin/.fastlane-wrapped:35:in 'Kernel#load'
        from /nix/store/sbf95ydaq89gi6qjw9n3y75wbwbl4zhm-fastlane-2.232.2/bin/.fastlane-wrapped:35:in '<main>'
```
### Expected behaviour

The help pager should open, but instead you get a crash.

### System metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.15.0) 2.33.0`
 - nixpkgs: `/nix/store/kxf3k5sdq5cbs13sm9w109p5m9lyzh7x-source`
```
### Notify maintainers

@nicknovitski @shahrukh330

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/534404
