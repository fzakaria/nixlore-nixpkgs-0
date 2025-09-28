From: "swebra" <swebra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/immich: Default host does not match Immich default, leading to IPv6-only listening
Date: Sun, 28 Sep 2025 20:23:05 +0000
Message-ID: <446995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446995
X-GitHub-Login: swebra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

`services.immich.host` (which is used to configure `IMMICH_HOST` in the `immich-server` service environment) has a default value of `localhost`, in contrast to [Immich's documented default](https://docs.immich.app/install/environment-variables/#ports) of `0.0.0.0`. In practice, I observed that this results in the service **only listening on IPv6** (in my IPv6-supporting network) and not on IPv4. This is a behavior difference compared to the "traditional" (non-Nix) Docker Compose experience that Immich recommends, which does listen on IPv4. IMO this difference is not intuitive nor obvious to a new user, and misaligns the experience from the Immich docs.


I don't fully understand the reason for this behavior, but I'm guessing it might relate to Node's base [`net:server.listen` behavior](https://nodejs.org/api/net.html#net_server_listen_port_host_backlog_callback) when IPv6 is available:
> If host is omitted, the server will accept connections on the [unspecified IPv6 address](https://en.wikipedia.org/wiki/IPv6_address#Unspecified_address) (::) when IPv6 is available, or the [unspecified IPv4 address](https://en.wikipedia.org/wiki/0.0.0.0) (0.0.0.0) otherwise.

### Steps to reproduce

1. Run the Immich service in an IPv6-supporting environment with the following configuration:
    ```nix
    services.immich = {
      enable = true;
    };
    ```
1. Observe that the service is listening on IPv6, both in `immich-server` logs (`journalctl -u immich-server -f`):
    ```
    Sep 28 13:33:59 julia-three immich[7002]: [Nest] 7002  - 2025-09-28, 1:33:59 p.m.     LOG [Api:Bootstrap] Immich Server is listening on http://[::1]:2283 [v1.140.1] [production]
    ```
    and through `sudo netstat -tulpn`:
    ```shell
    # no tcp (v4) entry to immich
    # ...
    tcp6       0      0 ::1:44669               :::*                    LISTEN      6872/immich
    ```
1. Update the configuration to specify a host of `0.0.0.0`:
    ```nix
    services.immich = {
      enable = true;
      host = "0.0.0.0";
    };
    ```
1. Observe that the service is now listening on IPv4:
    ```
    Sep 28 14:00:30 julia-three immich[7875]: [Nest] 7875  - 2025-09-28, 2:00:30 p.m.     LOG [Api:Bootstrap] Immich Server is listening on http://127.0.0.1:2283 [v1.140.1] [production]
    ```
    ```
    tcp        0      0 0.0.0.0:2283            0.0.0.0:*               LISTEN      7875/immich-api
    ```

Equivalent observations can be made when running Immich with Docker Compose (which in my experience has it listening on both IPv4 and IPv6), but afaik that's more to do with the container port-mapping than just the application itself.

### Expected behaviour

Immich listens on IPv4 by default.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

It might be worth double checking the behavior when `IMMICH_HOST` is unset, because it may be more maintainable to [not set it](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/services/web-apps/immich.nix#L351) when `services.immich.host`/`cfg.host` is undefined rather than using a default value.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.48, NixOS, 25.05 (Warbler), 25.05.20250925.25e53aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/vsa2x9ddj2gw260mj0v2ww4iwfny17vf-source`

### Notify maintainers

@jvanbruegge @Scrumplex 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/446995
