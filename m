From: "alexyao2015" <alexyao2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/snapserver: Deprecated and broken config options
Date: Sat, 29 Nov 2025 06:38:11 +0000
Message-ID: <466173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466173
X-GitHub-Login: alexyao2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Describe the bug

Having a few issues with the new snapcast module and posting this as a bug after reviewing the changed code.
 
- The tcp option in snapcast has been deprecated in favor of tcp-control and tcp-streaming. Leaving this in makes it impossible to use the new non deprecated options.
- The http.enabled option should default to true as it does in the [config file](https://github.com/badaix/snapcast/blob/2ddbdf8f9af897adbf542822dd45479b4d5bdad2/server/etc/snapserver.conf#L4). It is currently defaulted to false which makes things confusing
- The new [pipewire integration](https://github.com/badaix/snapcast/blob/2ddbdf8f9af897adbf542822dd45479b4d5bdad2/doc/pipewire-stream.md) does not currently work with this module because the systemd service must be a user service instead. I'm not sure if changing this would cause other issues though or if this should be a user configurable option

### Steps to reproduce

N/a

### Expected behaviour

N/a

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

N/a

### Notify maintainers

@mweinelt 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/466173
