From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "gixy: 0.1.21 -> 0.2.54, switch upstream to maintained gixy-ng fork"
Date: Mon, 28 Sep 2026 22:21:02 +0000
Message-ID: <568041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568041
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#527083

Breaks nixosTests.nginx:
```
Traceback (most recent call last):
  File "/nix/store/6qw7ra7cv1xr4wdhlm8xxqk44j9wnf9l-gixy-ng-0.2.54/bin/.gixy-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/6qw7ra7cv1xr4wdhlm8xxqk44j9wnf9l-gixy-ng-0.2.54/lib/python3.14/site-packages/gixy/cli/main.py", line 488, in main
    yoda.audit(path, fdata, is_stdin=False)
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6qw7ra7cv1xr4wdhlm8xxqk44j9wnf9l-gixy-ng-0.2.54/lib/python3.14/site-packages/gixy/core/manager.py", line 58, in audit
    self._audit_recursive(self.root.children)
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6qw7ra7cv1xr4wdhlm8xxqk44j9wnf9l-gixy-ng-0.2.54/lib/python3.14/site-packages/gixy/core/manager.py", line 91, in _audit_recursive
    self._audit_recursive(directive.children)
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6qw7ra7cv1xr4wdhlm8xxqk44j9wnf9l-gixy-ng-0.2.54/lib/python3.14/site-packages/gixy/core/manager.py", line 91, in _audit_recursive
    self._audit_recursive(directive.children)
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6qw7ra7cv1xr4wdhlm8xxqk44j9wnf9l-gixy-ng-0.2.54/lib/python3.14/site-packages/gixy/core/manager.py", line 91, in _audit_recursive
    self._audit_recursive(directive.children)
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6qw7ra7cv1xr4wdhlm8xxqk44j9wnf9l-gixy-ng-0.2.54/lib/python3.14/site-packages/gixy/core/manager.py", line 87, in _audit_recursive
    self.auditor.audit(directive)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/6qw7ra7cv1xr4wdhlm8xxqk44j9wnf9l-gixy-ng-0.2.54/lib/python3.14/site-packages/gixy/core/plugins_manager.py", line 82, in audit
    plugin.audit(directive)
    ~~~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/6qw7ra7cv1xr4wdhlm8xxqk44j9wnf9l-gixy-ng-0.2.54/lib/python3.14/site-packages/gixy/plugins/ssrf.py", line 34, in audit
    value = directive.args[0]
            ~~~~~~~~~~~~~~^^^
IndexError: list index out of range

```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568041
base-commit: b9d401cc6e78ea34d7bdb83b65623b789bc0d382
