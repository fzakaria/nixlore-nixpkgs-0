From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: puppet-bolt: Cannot determine basic system flavour (Puppet::Error)
Date: Sat, 19 Sep 2026 02:47:32 +0000
Message-ID: <564766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564766
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

*puppet-bolt* fails to run due to what looks like a failure to determine the host system based on a detection [which requires either `uid==0` or the *syslog* feature](https://github.com/puppetlabs/puppet/blob/10486dd9d1ace5558d99ddf95b8a5e93f7a2058e/lib/puppet/feature/base.rb#L9-L21).
The [gemfile for *puppet-bolt*](https://github.com/NixOS/nixpkgs/blob/4f71b03fbe2a112f07a08542de7b84a38cd00462/pkgs/by-name/pu/puppet-bolt/Gemfile) does not list the *syslog* gem (note that the [openvox gemfile lists syslog](https://github.com/NixOS/nixpkgs/blob/4f71b03fbe2a112f07a08542de7b84a38cd00462/pkgs/by-name/op/openvox/Gemfile#L9)), adding it might(!!) do the trick.
As per the log output below it does seem like that is being loaded though, so I'm kind of at a loss.

### Steps to reproduce

- `bolt plan run $plan_name_here`

I'm running this on 26.05, but the issue is most likely in the packaging so the host shouldn't really matter, only the *nixpkgs* from which *puppet-bolt* is built.

### Expected behaviour

If I try to run against 7e495b747b51f95ae15e74377c5ce1fe69c1765f, *puppet-bolt* does work and apply the configuration correctly.

### Screenshots

_No response_

### Relevant log output
```console
/nix/store/yv8w83pf1hr2j8nvnav3x9npcdpkfjn6-ruby3.4-logging-2.4.0/lib/ruby/gems/3.4.0/gems/logging-2.4.0/lib/logging.rb:10: warning: syslog was loaded from the standard library, but is not part of the default gems starting from Ruby 3.4.0.
You can add syslog to your Gemfile or gemspec to silence this warning.
/nix/store/r9z2yvqa3ld3lhbly5zalxkybx87jp86-ruby3.4-bolt-4.0.0/lib/ruby/gems/3.4.0/gems/bolt-4.0.0/lib/bolt/cli.rb:7: warning: benchmark was loaded from the standard library, but will no longer be part of the default gems starting from Ruby 4.0.0.
You can add benchmark to your Gemfile or gemspec to silence this warning.
/nix/store/hkfw2di1xikk43v0qjbibv2n1cvzqi0h-ruby3.4-puppet-8.10.0/lib/ruby/gems/3.4.0/gems/puppet-8.10.0/lib/puppet/util.rb:10: warning: ostruct was loaded from the standard library, but will no longer be part of the default gems starting from Ruby 4.0.0.
You can add ostruct to your Gemfile or gemspec to silence this warning.
/nix/store/hkfw2di1xikk43v0qjbibv2n1cvzqi0h-ruby3.4-puppet-8.10.0/lib/ruby/gems/3.4.0/gems/puppet-8.10.0/lib/puppet/feature/base.rb:21:in '<top (required)>': Cannot determine basic system flavour (Puppet::Error)
	from /nix/store/hkfw2di1xikk43v0qjbibv2n1cvzqi0h-ruby3.4-puppet-8.10.0/lib/ruby/gems/3.4.0/gems/puppet-8.10.0/lib/puppet.rb:91:in 'Kernel#require_relative'
	from /nix/store/hkfw2di1xikk43v0qjbibv2n1cvzqi0h-ruby3.4-puppet-8.10.0/lib/ruby/gems/3.4.0/gems/puppet-8.10.0/lib/puppet.rb:91:in '<module:Puppet>'
	from /nix/store/hkfw2di1xikk43v0qjbibv2n1cvzqi0h-ruby3.4-puppet-8.10.0/lib/ruby/gems/3.4.0/gems/puppet-8.10.0/lib/puppet.rb:38:in '<top (required)>'
	from /nix/store/hkfw2di1xikk43v0qjbibv2n1cvzqi0h-ruby3.4-puppet-8.10.0/lib/ruby/gems/3.4.0/gems/puppet-8.10.0/lib/puppet_pal.rb:9:in 'Kernel#require_relative'
	from /nix/store/hkfw2di1xikk43v0qjbibv2n1cvzqi0h-ruby3.4-puppet-8.10.0/lib/ruby/gems/3.4.0/gems/puppet-8.10.0/lib/puppet_pal.rb:9:in '<top (required)>'
	from /nix/store/ia49hz4981a7czzasrg2kdpim1wq22pb-ruby-3.4.9/lib/ruby/3.4.0/bundled_gems.rb:82:in 'Kernel.require'
	from /nix/store/ia49hz4981a7czzasrg2kdpim1wq22pb-ruby-3.4.9/lib/ruby/3.4.0/bundled_gems.rb:82:in 'block (2 levels) in Kernel#replace_require'
	from /nix/store/r9z2yvqa3ld3lhbly5zalxkybx87jp86-ruby3.4-bolt-4.0.0/lib/ruby/gems/3.4.0/gems/bolt-4.0.0/lib/bolt/pal.rb:99:in 'Bolt::PAL.load_puppet'
	from /nix/store/r9z2yvqa3ld3lhbly5zalxkybx87jp86-ruby3.4-bolt-4.0.0/lib/ruby/gems/3.4.0/gems/bolt-4.0.0/lib/bolt/pal.rb:55:in 'Bolt::PAL#initialize'
	from /nix/store/r9z2yvqa3ld3lhbly5zalxkybx87jp86-ruby3.4-bolt-4.0.0/lib/ruby/gems/3.4.0/gems/bolt-4.0.0/lib/bolt/cli.rb:760:in 'Class#new'
	from /nix/store/r9z2yvqa3ld3lhbly5zalxkybx87jp86-ruby3.4-bolt-4.0.0/lib/ruby/gems/3.4.0/gems/bolt-4.0.0/lib/bolt/cli.rb:760:in 'Bolt::CLI#bundled_content'
	from /nix/store/r9z2yvqa3ld3lhbly5zalxkybx87jp86-ruby3.4-bolt-4.0.0/lib/ruby/gems/3.4.0/gems/bolt-4.0.0/lib/bolt/cli.rb:432:in 'block (2 levels) in Bolt::CLI#execute'
	from /nix/store/r9z2yvqa3ld3lhbly5zalxkybx87jp86-ruby3.4-bolt-4.0.0/lib/ruby/gems/3.4.0/gems/bolt-4.0.0/lib/bolt/cli.rb:927:in 'Bolt::CLI#with_error_handling'
	from /nix/store/r9z2yvqa3ld3lhbly5zalxkybx87jp86-ruby3.4-bolt-4.0.0/lib/ruby/gems/3.4.0/gems/bolt-4.0.0/lib/bolt/cli.rb:395:in 'block in Bolt::CLI#execute'
	from /nix/store/r9z2yvqa3ld3lhbly5zalxkybx87jp86-ruby3.4-bolt-4.0.0/lib/ruby/gems/3.4.0/gems/bolt-4.0.0/lib/bolt/cli.rb:944:in 'Bolt::CLI#with_signal_handling'
	from /nix/store/r9z2yvqa3ld3lhbly5zalxkybx87jp86-ruby3.4-bolt-4.0.0/lib/ruby/gems/3.4.0/gems/bolt-4.0.0/lib/bolt/cli.rb:394:in 'Bolt::CLI#execute'
	from /nix/store/cxqqg64viw2vp3vlhmrhpk31npcjc9wv-bolt-4.0.0/lib/ruby/gems/3.4.0/gems/bolt-4.0.0/exe/bolt:11:in '<top (required)>'
	from /nix/store/cxqqg64viw2vp3vlhmrhpk31npcjc9wv-bolt-4.0.0/bin/.bolt-wrapped:35:in 'Kernel#load'
	from /nix/store/cxqqg64viw2vp3vlhmrhpk31npcjc9wv-bolt-4.0.0/bin/.bolt-wrapped:35:in '<main>'
```
### Additional context

This just as an aside here:
Personally I only use Bolt to manage the handful of OpenBSDs in my infrastructure (since everything else is Linux and thus NixOS).
OpenBSD however has recently switched to OpenVox instead, which is the community version.
I'd be in favour of switching from *puppet-bolt* to *openbolt*, in step with the *openvox* package already in *nixpkgs*.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.0, NixOS, 26.11 (Zokor), 26.11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev-bce6588
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/benaryorg/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/benaryorg/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/benaryorg/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/benaryorg/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/l7rg67vxjhnkavvnamcwiivnpcvbr7aj-lix-2.96.0-dev-bce6588/share`
 - nixpkgs: `/nix/store/zc0wixbcip014978mnyq7bxsvvvl9hcz-source`

### Notify maintainers

@uvNikita @anthonyroussel

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/564766
