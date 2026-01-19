From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tor: Issue with unix-socket targeting onion services.
Date: Mon, 19 Jan 2026 16:08:35 +0000
Message-ID: <481673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481673
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Since https://github.com/NixOS/nixpkgs/pull/440889 a UNIX socket targeted relay will cause the socket path to be added to the `BindPaths` field of the Tor unit.

I have noticed some major problems with this:
1. The socket may not be accessible at all times resulting in the Tor unit failing to start.
2. If the socket is re-created it will become inaccessible.
3. Tor can't be started if any of the UNIX sockets are not available, which may result in a single service having issues affecting all services. (It may be best to start Tor to serve N-1 sockets even if 1 socket isn't available).

### Steps to reproduce

1. Find a service that can listen on a UNIX socket.
2. Set it to create a socket.
3. Set Tor to serve that socket as an onion service.
4. Reboot a few times.

### Expected behaviour

Tor starts up correctly.

### Screenshots

_No response_

### Relevant log output

```console
tor.service: Failed to set up mount namespacing: /run/myservice/unix.sock: No such file or directory
tor.service: Failed at step NAMESPACE spawning /nix/store/bbjfvqbdy9sx3xa9m8cyh37wqg53m5b0-tor-0.4.8.21/bin/tor: No such file or directory
```

### Additional context

# Possible Solutions

It isn't 100% clear to me what the right solution is. I see a few options.

## Bind directory

I was previously doing this before the "fix" was added to the module. (And am still doing it to work around the recreation bug.) Instead of binding only the socket path we can bind the parent directory. This is more likely to be stable. But still has some concerns.

1. There is no real guarantee that the parent directory is stable.
2. Still has an ordering problem with the creation of the parent directory.
3. May expose unintended files to the service.

## User Responsibility

We can go back to not adding these to bind paths. This leaves making the socket accessible a problem for the user. The main benefit here is that the user will understand their system in a way that we can't assume here. For example I know that the parent directory is stable, otherwise empty and what unit creates it. So I can easily add the ordering rules and bind the right path. Another user may want to bind the socket directly but bind Tor to the other service so that it restarts after the socket is created.

## Provide Opt-out for Socket Binding

This would allow the default case to remain while allowing the user to opt-out to handle more complex cases. I don't really like this option because I'm not convinced that there are very many non-complex case. I say this because:
1. No sockets exist at boot, so there needs to be some ordering to be correct. We can't know this ordering by default.
2. Socket recreation breaks the service (silently). We also can't know that this doesn't happen by defualt.

Given these two I consider the current option of binding the exact path by default broken so I don't think it is a good idea to provide a broken default and force users to opt-out.

# Workaround

For now you can work around by adding a folder bind and proper dependencies.

```nix
systemd.services.tor = {
	after = [ config.systemd.services.nginx.name ];
	wants = [ config.systemd.services.nginx.name ];
	serviceConfig = {
		BindPaths = [(dirOf my-socket-path)];
	};
};
```

The `afters` and `requires` fix ordering on startup. Swap out `nginx` for whatever service creates your sockets.

The extra `BindPaths` means that even if the socket is recreated it is still accessible. (I'm not actually 100% sure why this works. I guess when deleted the old bind just goes away and leaves the dir bind remaining? But I did test it.)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.65, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/8phwxlwcgb2amik2jq6r0pblw90kqgzb-kfcxqcxb9hcq6x33sg4cmwakbb1ifwg9-source`

### Notify maintainers

@pacien @ju1m 
 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/481673
