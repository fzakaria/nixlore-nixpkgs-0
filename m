From: "shellhazard" <shellhazard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: changedetection-io: changedetection-io 0.54.2 is broken due to missing runtime dependencies, upstream issues
Date: Wed, 04 Mar 2026 20:56:53 +0000
Message-ID: <496696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496696
X-GitHub-Login: shellhazard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

changedetection-io was automatically updated to 0.53.5 #492485 without adding new runtime dependencies from `requirements.txt`: https://github.com/dgtlmoon/changedetection.io/compare/0.51.4...0.53.5#diff-4d7c51b1efe9043e44439a949dfd92e5827321b34082903477fd04876edb7552, at which point the package was broken. It was then automatically updated to 0.54.2 #495058 without resolving the issue .

The missing dependencies appear to be `flask_babel` and `diff-match-patch` which are both packaged. However, after overriding the package to include the missing dependencies a new issue appears:
```
changedetection.py[217659]: AttributeError: type object 'RequestContext' has no attribute 'session'
```
### Steps to reproduce

1. Enable the changedetection-io NixOS service and observe the output of `journalctl -u changedetectionio -n 30 -f`.
2. Add the following lines to the configuration and rebuild:
```nix
services.changedetection-io.package = pkgs.changedetection-io.overrideAttrs (oldAttrs: {
  propagatedBuildInputs = oldAttrs.propagatedBuildInputs ++ [
    pkgs.python313Packages.flask-babel
    pkgs.python313Packages.diff-match-patch
  ];
});
```
3. Observe that the service output no longer concerns missing runtime dependencies but instead the aforementioned error.
4. Adjust the above configuration to the following and rebuild:
```nix
package = pkgs.changedetection-io.overrideAttrs (oldAttrs: {
  version = "0.53.6";
  src = pkgs.fetchFromGitHub {
    owner = "dgtlmoon";
    repo = "changedetection.io";
    tag = "0.53.6";
    hash = "sha256-j7Dw6PLGt955wfQNriRHGtsJzCd50xpHJK0fqVvzIY4=";
  };
  propagatedBuildInputs = oldAttrs.propagatedBuildInputs ++ [
    pkgs.python313Packages.flask-babel
    pkgs.python313Packages.diff-match-patch
  ];
});
```
5. Observe that the service runs normally.

### Expected behaviour

changedetection-io runs without error.

### Screenshots

_No response_

### Relevant log output
```console
Mar 04 04:41:59 localhost changedetection.py[217659]: Traceback (most recent call last):
Mar 04 04:41:59 localhost changedetection.py[217659]:   File "/nix/store/2j4xr3bvjc9b03440r04bkqq4svv0h0y-changedetection-io-0.53.5/bin/.changedetection.py-wrapped", line 9, in <module>
Mar 04 04:41:59 localhost changedetection.py[217659]:     changedetectionio.main()
Mar 04 04:41:59 localhost changedetection.py[217659]:     ~~~~~~~~~~~~~~~~~~~~~~^^
Mar 04 04:41:59 localhost changedetection.py[217659]:   File "/nix/store/2j4xr3bvjc9b03440r04bkqq4svv0h0y-changedetection-io-0.53.5/lib/python3.13/site-packages/changedetectionio/__init__.py", line 411, in main
Mar 04 04:41:59 localhost changedetection.py[217659]:     app = changedetection_app(app_config, datastore)
Mar 04 04:41:59 localhost changedetection.py[217659]:   File "/nix/store/2j4xr3bvjc9b03440r04bkqq4svv0h0y-changedetection-io-0.53.5/lib/python3.13/site-packages/changedetectionio/flask_app.py", line 867, in changedetection_app
Mar 04 04:41:59 localhost changedetection.py[217659]:     socketio_server = init_socketio(app, datastore)
Mar 04 04:41:59 localhost changedetection.py[217659]:   File "/nix/store/2j4xr3bvjc9b03440r04bkqq4svv0h0y-changedetection-io-0.53.5/lib/python3.13/site-packages/changedetectionio/realtime/socket_server.py", line 219, in init_socketio
Mar 04 04:41:59 localhost changedetection.py[217659]:     _patch_flask_request_context_session()
Mar 04 04:41:59 localhost changedetection.py[217659]:     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
Mar 04 04:41:59 localhost changedetection.py[217659]:   File "/nix/store/2j4xr3bvjc9b03440r04bkqq4svv0h0y-changedetection-io-0.53.5/lib/python3.13/site-packages/changedetectionio/realtime/socket_server.py", line 208, in _patch_flask_request_context_session
Mar 04 04:41:59 localhost changedetection.py[217659]:     if getattr(RequestContext.session, 'fset', None) is not None:
Mar 04 04:41:59 localhost changedetection.py[217659]:                ^^^^^^^^^^^^^^^^^^^^^^
Mar 04 04:41:59 localhost changedetection.py[217659]: AttributeError: type object 'RequestContext' has no attribute 'session'
```
### Additional context

Dependencies aside, this is an issue with upstream that was [resolved with 0.53.6](https://github.com/dgtlmoon/changedetection.io/issues/3910#issuecomment-3938761899), but appears to have regressed again with later versions.

Reverting the package to 0.53.6 and adding the missing dependencies would stabilize it until the issue is resolved.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3, NixOS, 26.05 (Yarara), 26.05.20260227.dd9b079`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/kzqqrhnhh9q3dnrj3x10cdihmj09yc8p-source`

### Notify maintainers

cc @MikaelFangel @thanegill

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
GitHub: https://github.com/NixOS/nixpkgs/issues/496696
