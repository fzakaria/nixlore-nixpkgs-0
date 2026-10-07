From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalable-cli: 1.0.0 -> 1.1.0
Date: Wed, 07 Oct 2026 15:44:50 +0000
Message-ID: <566453.r5444741424@nixpkgs.nixlore.dev>
In-Reply-To: <566453@nixpkgs.nixlore.dev>
References: <566453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566453#pullrequestreview-5444741424
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

(Picked a random open PR to review: I try to review at least one PR for every one I open.)

## Commentary

Change looks good, but attempting some very basic validation of the executable fails for me:
```
$ ./result/bin/sc --help
Scalable Capital CLI

Usage: sc <COMMAND>

Commands:
  login         Authenticate and save a session
  logout        Remove a saved session
  whoami        Run the built-in WhoAmI query
  overnight     Show overnight savings account summary
  fixed-term    Read personal Fixed-Term savings accounts
  broker        Broker commands
  capabilities  List CLI capabilities
  help          Print this message or the help of the given subcommand(s)

Options:
  -h, --help
          Print help (see a summary with '-h')

  -V, --version
          Print version

Examples:
  sc login
  sc overnight
  sc broker context select --portfolio-id <PORTFOLIO_ID>
  sc broker overview

$ ./result/bin/sc whoami
Error: Platform failure: DBus error: The name is not activatable

Caused by:
  DBus error: The name is not activatable

$ ./result/bin/sc login
Error: Platform failure: DBus error: The name is not activatable

Caused by:
  DBus error: The name is not activatable
```
This error implies to me that there are some runtime dependencies that aren't properly being specified.

I see the same behaviour on the previous version, so given the rest of the PR looks good I'm going to merge on the basis that it makes nothing worse.

## Checklists

Updated package review checklist
Based on https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-updates

- [x] Package versioning matches [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)
- [x] Package name meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
- [x] Commit text meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
- [x] Maintainers notified
- [x] Metadata meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)
    - [x] Description (one sentence, no leading definite article, no package name, no terminal punctuation, factual)
    - [x] License (set and matches upstream)
    - [x] Source provenance (set if not building from source)
    - [x] Main program (set if appropriate)
    - [x] Maintainers set
- [x] Verify any changes to upstream source
- [x] Non-trivial packaging decisions documented
- [x] Patches upstreamed where possible
- [x] Typo &c. check
- [x] Checked with [`npb`](https://github.com/samestep/npb)
- [ ] Executables verified *See commentary*

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 7dd199b0e2993e37b4775ed66b1c291699608c9f → f10845596c378d29e56cabdc67bed5b40fd20473

Expand this for a reproducible command.
```sh
npb --base 7dd199b0e2993e37b4775ed66b1c291699608c9f --head f10845596c378d29e56cabdc67bed5b40fd20473 -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 1 package
- `scalable-cli`

<small>[My Nixpkgs reviewing templates](https://gist.github.com/me-and/a936c8a1b6f515d0fa261383e8344538)</small>

Reviewed-by: me-and <me-and@users.noreply.github.com>
