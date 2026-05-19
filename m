From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gixy: 0.1.21 -> 0.13.0; RFC: switch to maintained fork
Date: Tue, 19 May 2026 18:02:11 +0000
Message-ID: <471466.c4490594676@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466#issuecomment-4490594676
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MegaManSec Thanks for pointing that out. I'm looking into your fork now and triggered the following traceback.
```
nginx.conf> Traceback (most recent call last):
nginx.conf>   File "/nix/store/qg5v8lg8waqlysl69smr5skqphyqp7j1-gixy-0.3.2/bin/.gixy-wrapped", line 9, in <module>
nginx.conf>     sys.exit(main())
nginx.conf>              ~~~~^^
nginx.conf>   File "/nix/store/qg5v8lg8waqlysl69smr5skqphyqp7j1-gixy-0.3.2/lib/python3.13/site-packages/gixy/cli/main.py", line 307, in main
nginx.conf>     yoda.audit(path, fdata, is_stdin=False)
nginx.conf>     ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
nginx.conf>   File "/nix/store/qg5v8lg8waqlysl69smr5skqphyqp7j1-gixy-0.3.2/lib/python3.13/site-packages/gixy/core/manager.py", line 64, in audit
nginx.conf>     self._audit_recursive(self.root.children)
nginx.conf>     ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
nginx.conf>   File "/nix/store/qg5v8lg8waqlysl69smr5skqphyqp7j1-gixy-0.3.2/lib/python3.13/site-packages/gixy/core/manager.py", line 94, in _audit_recursive
nginx.conf>     self._audit_recursive(directive.children)
nginx.conf>     ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
nginx.conf>   File "/nix/store/qg5v8lg8waqlysl69smr5skqphyqp7j1-gixy-0.3.2/lib/python3.13/site-packages/gixy/core/manager.py", line 94, in _audit_recursive
nginx.conf>     self._audit_recursive(directive.children)
nginx.conf>     ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
nginx.conf>   File "/nix/store/qg5v8lg8waqlysl69smr5skqphyqp7j1-gixy-0.3.2/lib/python3.13/site-packages/gixy/core/manager.py", line 94, in _audit_recursive
nginx.conf>     self._audit_recursive(directive.children)
nginx.conf>     ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
nginx.conf>   File "/nix/store/qg5v8lg8waqlysl69smr5skqphyqp7j1-gixy-0.3.2/lib/python3.13/site-packages/gixy/core/manager.py", line 90, in _audit_recursive
nginx.conf>     self.auditor.audit(directive)
nginx.conf>     ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
nginx.conf>   File "/nix/store/qg5v8lg8waqlysl69smr5skqphyqp7j1-gixy-0.3.2/lib/python3.13/site-packages/gixy/core/plugins_manager.py", line 82, in audit
nginx.conf>     plugin.audit(directive)
nginx.conf>     ~~~~~~~~~~~~^^^^^^^^^^^
nginx.conf>   File "/nix/store/qg5v8lg8waqlysl69smr5skqphyqp7j1-gixy-0.3.2/lib/python3.13/site-packages/gixy/plugins/ssrf.py", line 35, in audit
nginx.conf>     value = directive.args[0]
nginx.conf>             ~~~~~~~~~~~~~~^^^
nginx.conf> IndexError: list index out of range
```
