From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: redmine: Fails to start after update
Date: Sat, 17 Jan 2026 19:25:18 +0000
Message-ID: <481126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481126
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

After updating nixpkgs, redmine service fails to start with the following error message:
```
systemd[1]: Starting redmine.service...
redmine-pre-start[428876]: rake aborted!
redmine-pre-start[428876]: LoadError: cannot load such file -- /nix/store/wiw1150ijkm08lp7ai6wvq2vadqzpslq-redmine-6.0.8/share/redmine/config/application (LoadError)
redmine-pre-start[428876]: /nix/store/wiw1150ijkm08lp7ai6wvq2vadqzpslq-redmine-6.0.8/share/redmine/Rakefile:5:in `<top (required)>'
redmine-pre-start[428876]: /nix/store/7iq2k8sjh0c6iqa1dnr7ynp37041afc1-redmine-env-6.0.8/lib/ruby/gems/3.3.0/gems/rake-13.3.1/exe/rake:27:in `<top (required)>'
redmine-pre-start[428876]: /nix/store/2jl10vmfw1fz8gf5h72gjb5z9rvjzw05-bundler-2.7.2/lib/ruby/gems/3.3.0/gems/bundler-2.7.2/lib/bundler/cli/exec.rb:59:in `load'
redmine-pre-start[428876]: /nix/store/2jl10vmfw1fz8gf5h72gjb5z9rvjzw05-bundler-2.7.2/lib/ruby/gems/3.3.0/gems/bundler-2.7.2/lib/bundler/cli/exec.rb:59:in `kernel_load'
redmine-pre-start[428876]: /nix/store/2jl10vmfw1fz8gf5h72gjb5z9rvjzw05-bundler-2.7.2/lib/ruby/gems/3.3.0/gems/bundler-2.7.2/lib/bundler/cli/exec.rb:23:in `run'
redmine-pre-start[428876]: /nix/store/2jl10vmfw1fz8gf5h72gjb5z9rvjzw05-bundler-2.7.2/lib/ruby/gems/3.3.0/gems/bundler-2.7.2/lib/bundler/cli.rb:456:in `exec'
redmine-pre-start[428876]: /nix/store/2jl10vmfw1fz8gf5h72gjb5z9rvjzw05-bundler-2.7.2/lib/ruby/gems/3.3.0/gems/bundler-2.7.2/lib/bundler/vendor/thor/lib/thor/command.rb:28:in `run'
redmine-pre-start[428876]: /nix/store/2jl10vmfw1fz8gf5h72gjb5z9rvjzw05-bundler-2.7.2/lib/ruby/gems/3.3.0/gems/bundler-2.7.2/lib/bundler/vendor/thor/lib/thor/invocation.rb:127:in `invoke_command'
redmine-pre-start[428876]: /nix/store/2jl10vmfw1fz8gf5h72gjb5z9rvjzw05-bundler-2.7.2/lib/ruby/gems/3.3.0/gems/bundler-2.7.2/lib/bundler/vendor/thor/lib/thor.rb:538:in `dispatch'
redmine-pre-start[428876]: /nix/store/2jl10vmfw1fz8gf5h72gjb5z9rvjzw05-bundler-2.7.2/lib/ruby/gems/3.3.0/gems/bundler-2.7.2/lib/bundler/cli.rb:35:in `dispatch'
redmine-pre-start[428876]: /nix/store/2jl10vmfw1fz8gf5h72gjb5z9rvjzw05-bundler-2.7.2/lib/ruby/gems/3.3.0/gems/bundler-2.7.2/lib/bundler/vendor/thor/lib/thor/base.rb:584:in `start'
redmine-pre-start[428876]: /nix/store/2jl10vmfw1fz8gf5h72gjb5z9rvjzw05-bundler-2.7.2/lib/ruby/gems/3.3.0/gems/bundler-2.7.2/lib/bundler/cli.rb:29:in `start'
redmine-pre-start[428876]: /nix/store/7iq2k8sjh0c6iqa1dnr7ynp37041afc1-redmine-env-6.0.8/lib/ruby/gems/3.3.0/gems/bundler-2.7.2/exe/bundle:28:in `block in <top (required)>'
redmine-pre-start[428876]: /nix/store/2jl10vmfw1fz8gf5h72gjb5z9rvjzw05-bundler-2.7.2/lib/ruby/gems/3.3.0/gems/bundler-2.7.2/lib/bundler/friendly_errors.rb:118:in `with_friendly_errors'
redmine-pre-start[428876]: /nix/store/7iq2k8sjh0c6iqa1dnr7ynp37041afc1-redmine-env-6.0.8/lib/ruby/gems/3.3.0/gems/bundler-2.7.2/exe/bundle:20:in `<top (required)>'
redmine-pre-start[428876]: /nix/store/wiw1150ijkm08lp7ai6wvq2vadqzpslq-redmine-6.0.8/share/redmine/bin/bundle:4:in `load'
redmine-pre-start[428876]: /nix/store/wiw1150ijkm08lp7ai6wvq2vadqzpslq-redmine-6.0.8/share/redmine/bin/bundle:4:in `<main>'
redmine-pre-start[428876]: (See full trace by running task with --trace)
systemd[1]: redmine.service: Control process exited, code=exited, status=1/FAILURE
```
### Steps to reproduce

Just upgrade nixpkgs and watch for activation failure caused by redmine. Subsequent manual restarts fail too.

### Expected behaviour

Redmine can be started sucesfully.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Likely caused by #479774.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.65, NixOS, 25.11 (Xantusia), 25.11.20260115.d4fa45d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/lh1i47qfb8ryhp178xi7jjcj8icp7ss2-source`

### Notify maintainers

@aanderse @felixsinger @megheaiulian

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481126
