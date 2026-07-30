From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `$out/skills` vs `$out/share/$pname/skills`
Date: Thu, 30 Jul 2026 15:02:46 +0000
Message-ID: <547426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547426
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is about where skills distributed along with packages should go. The alternatives seems to be:

* `$out/skills`
	* pros: simple
	* cons: prone to collide
* `$out/share/$pname/skills`
	* pros: no collisions, easy to tell what the source is
	* cons: requires a glob in buildEnv or symlinkJoin environments to enumerate all skills
* `$out/share/skills/$pname` (added 4th august, from discussion below)
	* pros: no collisions, easy to tell what the source is
	* cons: none?

_(pros and cons are written from my biased pov)_

Current state:

```
$ nix-locate --regex '^/skills'
grafanaPlugins.yesoreyeram-infinity-datasource.out              2 d /nix/store/vrb418r9v0hrqcvkkifdvbi8dfb4nli1-yesoreyeram-infinity-datasource-3.10.1/skills
worktrunk.out                                         2 d /nix/store/9waxhq3blab5k4ldnbhnm4j2ky7c85ix-worktrunk-0.66.0/skills
hunk.out                                              0 s /nix/store/svygwrxmdn35hwy12cglg5xclrak3mzz-hunk-0.17.3/skills
ctx7.out                                              3 d /nix/store/wnhx8dwfv8fvggrxay6fs47y5i10dh9f-ctx7-0.5.5/skills
crossfire-arch.out                                  115 d /nix/store/6r0qxzzpaf6bfwa3c2x7dfkp0d8q31k0-crossfire-arch-2025-04/skills
context7-mcp.out                                      3 d /nix/store/0kxlvy2hbxmr90nz0mrhmbxnyx9gqff2-context7-mcp-3.2.3/skills
agent-browser.out                                     1 d /nix/store/azkmzndviabaaqk8qf4mjb8mbrac9wlj-agent-browser-0.27.0/skills

$ nix-locate --regex '^/share/[^/]*/skills'
nu_scripts.out                                        2 d /nix/store/fvkkzc1ngcwrbzdpgy8j1kgpnwqjy7ww-nu_scripts-0-unstable-2026-07-15/share/nu_scripts/skills
hunk.out                                              1 d /nix/store/svygwrxmdn35hwy12cglg5xclrak3mzz-hunk-0.17.3/share/hunk/skills

$ nix-locate --regex '^/share/skills'
```

While I do not use skills or agents myself, I saw this issue came up in https://github.com/NixOS/nixpkgs/pull/546881 and I think it makes sense to come a consensus sooner rather than later.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/547426
