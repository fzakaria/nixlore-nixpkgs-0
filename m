From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nginx: `proxyResolveWhileRunning` with `proxyPass` does not rewrite URLs correctly
Date: Wed, 06 May 2026 23:50:40 +0000
Message-ID: <517476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517476
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`services.nginx.proxyResolveWhileRunning = true;` breaks the expected `proxyPass` behavior.

When enabled, the nginx module emits `proxy_pass` through a variable:
```nginx
set $nix_proxy_target "http://backend/";
proxy_pass $nix_proxy_target;
```
instead of the normal literal form:
```nginx
proxy_pass http://backend/;
```
This breaks URL rewriting:

For example, with `location."/api/".proxyPass = "http://127.0.0.1:3000/";`, the expected request rewriting looks like:
```
GET /api/foo -> upstream /foo
```
When `proxyResolveWhileRunning = true;`, all requests go to the upstream without adding the trailing path segments:
```
GET /api/foo -> upstream /
```
This happens because nginx handles variables in proxy_pass differently; the URI part
of the variable target is used literally, and nginx does not apply the usual location-
prefix replacement behavior.

### Workaround

In case anyone else runs into this issue, I resolved this by removing `proxyResolveWhileRunning` and instead configuring `upstreams` to get runtime DNS lookups:
```nix
services.nginx = {
  enable = true;

  # resolve our `backend`'s hostname periodically at runtime
  upstreams = {
    "backend" = {
      servers."my-cool.backend.com:443".resolve = true;
      extraConfig = ''
        zone backend 64k;
      '';
    };
  };

  # resolve DNS names from local stub resolver
  resolver = {
    addresses = [ "127.0.0.53" ];
    valid = "60s";
    ipv4 = true;
    ipv6 = true;
  };

  virtualHosts."example.com" = {
    locations = {
      "/api/" = {
        proxyPass = "https://backend/";
      };
    };
  };
};
```
### Steps to reproduce
```nix
{ ... }:
{
  services.nginx = {
    enable = true;

    proxyResolveWhileRunning = true;

    # `proxyResolveWhileRunning` requires a `resolver`
    resolver = {
      addresses = [ "1.1.1.1" ];
      valid = "60s";
    };

    virtualHosts.localhost.locations."/echo/" = {
      # Normal:
      # - `http://localhost/echo/foo/` -> `https://httpbin.org/anything/foo/`
      # With `proxyResolveWhileRunning = true`:
      # - `http://localhost/echo/foo/` -> `https://httpbin.org/anything/` (404)
      proxyPass = "https://httpbin.org/anything/";
    };
  };

  networking.firewall.allowedTCPPorts = [ 80 ];
}

```
```bash
# Without `proxyResolveWhileRunning` (expected output)
$ curl http://localhost/echo/foo
{
  "args": {},
  "data": "",
  "files": {},
  "form": {},
  "headers": {
    "Accept": "*/*",
    "Host": "localhost",
    "User-Agent": "curl/8.18.0",
    "X-Amzn-Trace-Id": "Root=1-69fbc859-391f1fb066bac4890babc013",
    "X-Forwarded-Host": "localhost",
    "X-Forwarded-Server": "nixos"
  },
  "json": null,
  "method": "GET",
  "origin": "1.2.3.4",
  "url": "https://localhost/anything/foo"
}

# With `proxyResolveWhileRunning`, this hits a non-existent endpoint
# on httpbin.org (https://httpbin.org/anything/ -> 404)
$ curl http://localhost/echo/foo
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 3.2 Final//EN">
<title>404 Not Found</title>
<h1>Not Found</h1>
<p>The requested URL was not found on the server.  If you entered the URL manually please check your spelling and try again.</p>
```
### Expected behaviour

Ideally `proxyResolveWhileRunning` doesn't silently break `proxyPass`.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.24, NixOS, 26.05 (Yarara), 26.05test`
- multi-user?: `no`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.6`
- nixpkgs: `not found`

### Notify maintainers

cc @mweinelt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/517476
