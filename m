From: "MaybeJustJames" <MaybeJustJames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: balena-cli: has empty `@balena/compose-parser/bin/`, breaking `balena push`
Date: Thu, 28 May 2026 12:38:53 +0000
Message-ID: <525202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525202
X-GitHub-Login: MaybeJustJames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`balena push` fails immediately after finding the docker-compose.yml file:
```
[Debug]   docker-compose.yml file found at "."
Could not parse stderr line as JSON: /bin/sh: 1: /nix/store/rcr4bagndxrrzmx02xj5bk86x7a1m21i-balena-cli-25.1.3/lib/node_modules/balena-cli/node_modules/@balena/compose-parser/bin/balena-compose-parser: not found
Error parsing composition file "docker-compose.yml":
Unexpected end of JSON input
```
Balena cli version:
```
$ balena --version
balena-cli/25.1.3 linux-arm64 node-v24.14.1
```
### Steps to reproduce

1. Run `balena push <local-mode-device-ip>` against a multi-container project with a `docker-compose.yml`.

### Expected behaviour

The docker-compose file is parsed correctly with `@balena/compose-parser`.

### Screenshots

_No response_

### Relevant log output
```console
[debug] Deprecation check: Cache miss for the balena CLI next major version release date.
[debug] Will query https://registry.npmjs.org/balena-cli/26.0.0
[Debug]   Using build source directory: . 
[Debug]   Pushing to local device: ***.***.***.***
[Debug]   Checking we can access device
[Debug]   Sending request to http://***.***.***.***:48484/ping
[debug] Event tracking error: Timeout awaiting 'response' for 0ms
[Debug]   Checking device supervisor version: 17.4.2
[Info]    Starting build on device ***.***.***.***
[Debug]   Loading project...
[Debug]   Resolving project...
[Debug]   docker-compose.yml file found at "."
Could not parse stderr line as JSON: /bin/sh: 1: /nix/store/rcr4bagndxrrzmx02xj5bk86x7a1m21i-balena-cli-25.1.3/lib/node_modules/balena-cli/node_modules/@balena/compose-parser/bin/balena-compose-parser: not found
Error parsing composition file "docker-compose.yml":
Unexpected end of JSON input

SyntaxError: Error parsing composition file "docker-compose.yml":
Unexpected end of JSON input
    at JSON.parse (<anonymous>)
    at Object.parse (/nix/store/rcr4bagndxrrzmx02xj5bk86x7a1m21i-balena-cli-25.1.3/lib/node_modules/balena-cli/node_modules/@balena/compose-parser/dist/compose.js:43:31)
    at async parseComposePaths (/nix/store/rcr4bagndxrrzmx02xj5bk86x7a1m21i-balena-cli-25.1.3/lib/node_modules/balena-cli/build/utils/compose_ts.js:66:16)
    at async loadProject (/nix/store/rcr4bagndxrrzmx02xj5bk86x7a1m21i-balena-cli-25.1.3/lib/node_modules/balena-cli/build/utils/compose_ts.js:96:35)
    at async Object.deployToDevice (/nix/store/rcr4bagndxrrzmx02xj5bk86x7a1m21i-balena-cli-25.1.3/lib/node_modules/balena-cli/build/utils/device/deploy.js:101:21)
    at async PushCmd.pushToDevice (/nix/store/rcr4bagndxrrzmx02xj5bk86x7a1m21i-balena-cli-25.1.3/lib/node_modules/balena-cli/build/commands/push/index.js:96:13)
    at async PushCmd.run (/nix/store/rcr4bagndxrrzmx02xj5bk86x7a1m21i-balena-cli-25.1.3/lib/node_modules/balena-cli/build/commands/push/index.js:35:17)
    at async PushCmd._run (/nix/store/rcr4bagndxrrzmx02xj5bk86x7a1m21i-balena-cli-25.1.3/lib/node_modules/balena-cli/node_modules/@oclif/core/lib/command.js:182:22)
    at async Config.runCommand (/nix/store/rcr4bagndxrrzmx02xj5bk86x7a1m21i-balena-cli-25.1.3/lib/node_modules/balena-cli/node_modules/@oclif/core/lib/config/config.js:456:25)
    at async run (/nix/store/rcr4bagndxrrzmx02xj5bk86x7a1m21i-balena-cli-25.1.3/lib/node_modules/balena-cli/node_modules/@oclif/core/lib/main.js:97:16)

For further help or support, visit:
https://www.balena.io/docs/reference/balena-cli/#support-faq-and-troubleshooting
```
### Additional context

_No response_

### System metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (1.7 KiB download, 4.2 KiB unpacked):
  /nix/store/k054wzc20rss94fcf0yq58fj5bpvanqz-nix-info
copying path '/nix/store/k054wzc20rss94fcf0yq58fj5bpvanqz-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-linux"`
 - host os: `Linux 7.0.4+deb14-arm64, Debian GNU/Linux, noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/q4hhz534z6nq15r2p2r5z563l0rlk51h-nixpkgs/nixpkgs`
```
### Notify maintainers

@kalebpace @doronbehar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/525202
