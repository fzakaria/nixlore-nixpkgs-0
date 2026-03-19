From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/autobrr: Incorrect argument passed to dasel
Date: Thu, 19 Mar 2026 07:27:50 +0000
Message-ID: <501244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501244
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The argument `-f` has been removed from dasel which is used in the ExecStartPre command of autobrr which causes the systemd service to crash.

### Steps to reproduce

enable autobrr service

### Expected behaviour

Dasel gets called with correct argumets and doesn't crash

### Screenshots

_No response_

### Relevant log output
```console
Mar 19 08:13:17 server systemd[1]: autobrr.service: Scheduled restart job, restart counter is at 4.
Mar 19 08:13:17 server systemd[1]: Starting Autobrr...
Mar 19 08:13:17 server bash[1075]: Usage: dasel query [<query>] [flags]
Mar 19 08:13:17 server bash[1075]: [default] Execute a query
Mar 19 08:13:17 server bash[1075]: Arguments:
Mar 19 08:13:17 server bash[1075]:   [<query>]    The query to execute.
Mar 19 08:13:17 server bash[1075]: Flags:
Mar 19 08:13:17 server bash[1075]:   -h, --help                     Show context-sensitive help.
Mar 19 08:13:17 server bash[1075]:       --var=VARIABLES            Variables to pass to the query. E.g. --var
Mar 19 08:13:17 server bash[1075]:                                  foo="bar" --var baz=json:file:./some/file.json
Mar 19 08:13:17 server bash[1075]:       --rw-flag=EXT-READ-WRITE-FLAGS
Mar 19 08:13:17 server bash[1075]:                                  Read/Write flag to customise parsing/output.
Mar 19 08:13:17 server bash[1075]:                                  Applies to read + write E.g. --rw-flag
Mar 19 08:13:17 server bash[1075]:                                  csv-delimiter=;
Mar 19 08:13:17 server bash[1075]:       --read-flag=EXT-READ-WRITE-FLAGS
Mar 19 08:13:17 server bash[1075]:                                  Reader flag to customise parsing. E.g.
Mar 19 08:13:17 server bash[1075]:                                  --read-flag xml-mode=structured
Mar 19 08:13:17 server bash[1075]:       --write-flag=EXT-READ-WRITE-FLAGS
Mar 19 08:13:17 server bash[1075]:                                  Writer flag to customise output. E.g.
Mar 19 08:13:17 server bash[1075]:                                  --write-flag csv-delimiter=;
Mar 19 08:13:17 server bash[1075]:   -i, --in=STRING                The format of the input data.
Mar 19 08:13:17 server bash[1075]:   -o, --out=STRING               The format of the output data.
Mar 19 08:13:17 server bash[1075]:       --root                     Return the root value.
Mar 19 08:13:17 server bash[1075]:       --unstable                 Allow access to potentially unstable features.
Mar 19 08:13:17 server bash[1075]:       --it                       Run in interactive mode (alpha).
Mar 19 08:13:17 server bash[1075]:   -c, --config="~/dasel.yaml"    Path to config file
Mar 19 08:13:17 server bash[1075]: dasel: error: unknown flag -f, did you mean one of "-h", "-i", "-o", "-c"?
Mar 19 08:13:17 server systemd[1]: autobrr.service: Control process exited, code=exited, status=80/n/a
Mar 19 08:13:17 server systemd[1]: autobrr.service: Failed with result 'exit-code'.
```
### Additional context

Dasel has recently been upgraded to version 3 which is a major rewrite.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.18, NixOS, 26.05 (Yarara), 26.05.20260317.cda4854`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/l6swpsz0772pwm719pq1bhl576jrrs30-source`

### Notify maintainers

@av-gal

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/501244
