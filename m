From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?.NET_Core_tooling_stops_working_due_to_`=C3=B1`_in_release_code?= =?utf-8?q?name_and_lack_of_HTTP_headers_sanitization?=
Date: Wed, 29 May 2024 09:39:52 +0000
Message-ID: <315574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315574
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT1: Series of issues filed in ends up with this one https://github.com/Azure/azure-sdk-for-net/issues/44300

EDIT2: there are more issues across .NET than just Azure SDK (eg: NuGet has it's own faulty implementation), see the discussion for details.

### Describe the bug
Yesterday evening I ran update to latest `nixos-unstable`, today when using [`msgraph-cli`](https://github.com/NixOS/nixpkgs/pull/314619) I'm running across `Request headers must contain only ASCII characters.` errors.

Running it with debug I have noticed following header:
```
User-Agent:azsdk-net-Identity/1.10.4 (.NET 8.0.5; NixOS 24.11 (Vicuña))
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. run (probably) anything doing HTTP requests using .NET SDK/azsdk on latest nixos-unstable
2. get the error

### Expected behavior
I'm quite sure this is improper escaping on the side of .NET SDK, but still using non-latin characters in names NixOS might yield such errors here and there.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315574
