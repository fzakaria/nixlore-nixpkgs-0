From: "songpola" <songpola@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netavark expects `services.firewalld.settings` to generate booleans as `yes`/`no`
Date: Tue, 24 Mar 2026 03:48:29 +0000
Message-ID: <502922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502922
X-GitHub-Login: songpola
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Hi there! While configuring `services.firewalld.settings` on NixOS, I noticed that Nix boolean values are currently being rendered literally as `true` or `false` in the generated `firewalld.conf` file. However, [upstream `firewalld.conf`](https://github.com/firewalld/firewalld/blob/main/config/firewalld.conf) expects boolean values to be formatted as `yes` or `no`. 


### Steps to reproduce

1. Add a boolean configuration to `services.firewalld.settings` in your `configuration.nix`. For example:
   ```nix
   services.firewalld = {
     enable = true;
     settings = {
       StrictForwardPorts = false; # optional; this is the default
     };
   };
   ```
2. Apply the configuration (e.g., `sudo nixos-rebuild switch`).
3. Inspect the generated configuration file at `/etc/firewalld/firewalld.conf`. Notice that the property is written as `StrictForwardPorts=false`.
4. Attempt to run a Podman container with a published port (e.g., `sudo podman run --rm -p 8080:80 caddy`).
5. Observe the parsing warning thrown by `netavark`.

### Expected behaviour

The NixOS module should automatically map Nix booleans (`true`/`false`) passed into `services.firewalld.settings` to the `yes`/`no` strings required by the `firewalld.conf` specification.

### Screenshots

_No response_

### Relevant log output

```console
$ sudo podman run --rm -p 8080:80 caddy
[WARN  netavark::firewall::firewalld] unexpected value from StrictForwardPorts property: false
...
```

### Additional context

I originally discovered this issue while trying to run Podman containers with published ports. `netavark` interacts with the `firewalld` configuration and throws a parsing warning because it encounters `false` instead of `no` for properties like `StrictForwardPorts`. 

Thanks for taking a look at this!

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.12.76, NixOS, 25.11 (Xantusia), 25.11.20260318.fea3b36`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.31.2`
- nixpkgs: `/nix/store/wasfs3790vk4l52zqwccbgsbmczbd6aj-source`

### Notify maintainers

@Prince213 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/502922
