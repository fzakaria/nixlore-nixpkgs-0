From: "hnaderi" <hnaderi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cloudflare-warp : tunnel does not work with 2026.1.150.0
Date: Fri, 27 Mar 2026 14:31:23 +0000
Message-ID: <504119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504119
X-GitHub-Login: hnaderi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Cloudflare WARP fails to establish a tunnel with client version 2026.1.150.0. Rolling back to 2025.10.186.0 restores normal operation.
Environment:

OS: NixOS 26.05 (Yarara)
WARP version (broken): 2026.1.150.0
WARP version (working): 2025.10.186.0
Protocol: MASQUE (default)
Local DNS resolver: dnscrypt-proxy bound to 127.0.0.1:53

Symptoms:

Tunnel interface (CloudflareWARP) is created briefly then immediately destroyed
warp-cli status shows the client failing to connect in tunnel mode
Proxy mode works fine with the same version

### Steps to reproduce

1- Enable the cloudflare-warp service:
```nix
  services.cloudflare-warp = {
    enable = true;
  };
```
2- Set mode to any of the `warp`, `warp+dot`, `warp+doh`, `tunnel_only`
3- `warp-cli connect`

### Expected behaviour

`warp-cli connect` connects and sets up the tunnel.

### Screenshots

_No response_

### Relevant log output

```console
WARN dns_proxy::errors: DnsProxy Io e=ResolveError { kind: Proto(ProtoError { 
  kind: Io(Os { code: 99, kind: AddrNotAvailable, 
  message: "Cannot assign requested address" }) }) }

WARN connectivity_check: Tunnel trace failed error=ReqwestError(reqwest::Error { 
  kind: Request, url: "https://connectivity.cloudflareclient.com/cdn-cgi/trace", 
  source: TimedOut })

WARN warp_connection::connection: Connection task experienced error 
  task_name="Tunnel in/out loop" 
  err=TunnelError(SocketRecv(Custom { kind: BrokenPipe, error: "connection closed" }))
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.19, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.3`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/504119
