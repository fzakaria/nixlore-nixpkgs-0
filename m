From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stack: cannot access stackage and other places due to missing TLS certificate
Date: Sat, 14 Mar 2026 11:12:24 +0000
Message-ID: <499796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499796
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Stack cannot access many sites due to missing TLS certificates

### Steps to reproduce

Run `stack new test simple`

### Expected behaviour

Sites are accessed 

### Screenshots

_No response_

### Relevant log output

```console
Error: [S-1688]
       Stack failed to download the template simple from https://api.github.com/repos/commercialhaskell/stack-templates/contents/simple.hsfiles.
       
       While downloading, Stack encountered an HTTP error. Stack made the request:
       
       Request {
         host                 = "api.github.com"
         port                 = 443
         secure               = True
         requestHeaders       = [("User-Agent","The Haskell Stack")]
         path                 = "/repos/commercialhaskell/stack-templates/contents/simple.hsfiles"
         queryString          = ""
         method               = "GET"
         proxy                = Nothing
         rawBody              = False
         redirectCount        = 10
         responseTimeout      = ResponseTimeoutDefault
         requestVersion       = HTTP/1.1
         proxySecureMode      = ProxySecureWithConnect
       }
       
       
       and the content of the error was:
       
       InternalException (HandshakeFailed (Error_Protocol "certificate has unknown CA" UnknownCa))
```

### Additional context

Based on talking on matrix for stack relevant links:
- https://github.com/commercialhaskell/stack/pull/6854
- https://github.com/haskell-tls/hs-tls/issues/518

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.16, NixOS, 26.05 (Yarara), 26.05pre958961.aca4d95fce49`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/6382cx6svrbcql01fpgadb4l07ydg5jh-nixos/nixos`
```

### Notify maintainers

@cdepillabout 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/499796
