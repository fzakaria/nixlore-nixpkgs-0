From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchurl: misleading error messages for 4xx and 5xx responses since curl 8.17.0
Date: Mon, 22 Dec 2025 23:07:39 +0000
Message-ID: <473439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473439
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Since curl 8.17.0 (https://github.com/NixOS/nixpkgs/commit/d6681923240fbd2b44baf680c6ff743a89840022), fetchurl prints a misleading error message when the fetched URL returns an HTTP 4xx or 5xx response. For example,

```
trying https://tools-httpstatus.pickup-services.com/404
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) SSL certificate OpenSSL verify result: self-signed certificate in certificate chain (19)
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) SSL certificate OpenSSL verify result: self-signed certificate in certificate chain (19)
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
Warning: left.
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) SSL certificate OpenSSL verify result: self-signed certificate in certificate chain (19)
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) SSL certificate OpenSSL verify result: self-signed certificate in certificate chain (19)
error: cannot download 404 from any mirror
```

is printed when trying to build the following minimal derivation:

```nix
{
  fetchurl,
}:

fetchurl {
  url = "https://tools-httpstatus.pickup-services.com/404";
  hash = "sha256-gq2nGwpaStgaVI1pL63xygxOI/z53o+zLwiKizG98Ks="; # Pick any hash except empty/fake hash
}
```

Before curl 8.17.0, fetchurl logs would contain the status code that caused the fetch to fail. Something like

```
curl: (22) The requested URL returned error: 404
```

instead of

```
curl: (22) SSL certificate OpenSSL verify result: self-signed certificate in certificate chain (19)
```

(Note that `cannot download 404 from any mirror` is in the first fetchurl log because `404` is part of the URL path.)

This behavior can be narrowed down to the specific combination of `--fail` and `--insecure` being passed to curl when a non-empty/fake hash is specified in the fetchurl call.

Some examples of plain curl 8.17.0 calls:

```
> curl --insecure --fail https://tools-httpstatus.pickup-services.com/404
curl: (22) SSL certificate OpenSSL verify result: self-signed certificate in certificate chain (19)
> curl --fail https://tools-httpstatus.pickup-services.com/404
curl: (22) The requested URL returned error: 404
> curl --insecure --fail https://example.com/this/does/not/exist.zip
curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
> curl --fail https://example.com/this/does/not/exist.zip
curl: (22) The requested URL returned error: 404
```

The last example results in a slightly different but probably related error which I've also seen in the wild (in the context of fetchurl) quite a few times now.

This behavior has also led to some confusion in recent issues/PRs regarding build failures: #473326, #473244, #471645 (just some examples).

### Steps to reproduce

Try to build the derivation from the previous section and check the build logs.

### Expected behaviour

fetchurl logs should contain the relevant status code instead of other potentially misleading errors when fetching fails due to a 4xx or 5xx response.

### Screenshots

_No response_

### Relevant log output

_No response_

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.20251220.b3aad46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/sizirny50f893gx0gbivbqyys4fxghnq-source`

### Notify maintainers

Not sure who to mention here.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/473439
