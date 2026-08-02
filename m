From: "ashsystems" <ashsystems@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discourse v2026.1.4 -> 2026.7.0 [tracking issue]
Date: Sun, 02 Aug 2026 01:50:03 +0000
Message-ID: <548288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548288
X-GitHub-Login: ashsystems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version of discourse in nixpkgs became outdated on June 30th (and fails to build as of recent nixpkgs updates?), and the new ESR version (.7) was released a few days back. I have been working (on this [nixpkgs fork](https://github.com/ashsystems/nixpkgs/tree/update-discourse) ) to update it, but I've encountered some trouble that might mark the end of my attempt, at least for now.

(I host a discourse forum on a NixOS machine, if I'm unable to do this update I'll likely just make a wrapper for the officially supported docker install)

I'm making this issue so that others who want to work on this have a better starting point.

### State of the fork

[diff that this references](https://github.com/NixOS/nixpkgs/compare/master...ashsystems:nixpkgs:update-discourse)

- updates to `discourse_default_settings` and `nginx.conf` have been applied
- update.py has been updated to work with the newly-added ruby path dependencies under `migrations/`
- the `discourse-assets` and `discourse` packages successfully build
- the `testScript` in `discourse.tests` runs sucessfully until it attempts `curl -sS -f https://${discourseDomain}`

around that time, things break
- nginx logs `upstream timed out` and the `curl` request returns 502
- there is a segfault in the ruby gem `mini_racer-0.21.4` file `mini_racer_extension.so`

this segfault (in the same ruby version, but a slightly different mini_racer version) has been reported https://github.com/rubyjs/mini_racer/issues/422 as of may 30th by someone else, but with no further information.

The same version of mini_racer and ruby is used in the official [discourse dockerfile](https://github.com/discourse/discourse_docker/blob/main/image/base/Dockerfile) and like https://github.com/rubyjs/mini_racer/issues/422#issuecomment-4610569168 mentions, this seems to involve a conflict with other dependencies, which was triggered by a newer version of ruby.

### To reproduce

clone https://github.com/ashsystems/nixpkgs/tree/update-discourse and run `nix build -L discourse.tests` 

**WARNING** after the segfault the various bundle processes will print nearly 450,000 lines of logs, which on my machine took over 15 minutes. be prepared to hit ctrl+c quickly to keep the relevant portion in your buffer, or to wait it out and use `nix log` to view them afterwards.  (this is why I have not attached any logs to this issue, they are beyond the upload limit)


### I'll post updates if I get any new information.

CC relevant package maintainers: @leona-ya @talyz

This issue should resolve https://github.com/NixOS/nixpkgs/issues/540283 when completed

No LLMs were involved in the creation of this issue or the code I have written.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/548288
