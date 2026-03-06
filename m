From: "aziraphail" <aziraphail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jiratui: 1.3.0 fails to build - missing uv_build build dependency
Date: Fri, 06 Mar 2026 04:52:22 +0000
Message-ID: <497091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497091
X-GitHub-Login: aziraphail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`nixpkgs#jiratui` fails to build at version 1.3.0. The package uses `uv_build` as its build backend, but it is not listed as a build dependency in the nixpkgs expression, causing the build to fail.

## Steps to Reproduce
```
nix profile install nixpkgs#jiratui
```
## Error
```
ERROR Missing dependencies:
     uv_build<0.10.0,>=0.9.2
```
Full error:
```
error: Cannot build '/nix/store/dx6y1462xmq7cigf9jjlq2i5qp07k7d2-jiratui-1.3.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/c1zd5rkib8njsvm0lpmsvd121c7jc0hh-jiratui-1.3.0
         /nix/store/i4sqxhvh7c9rqhgggxv4839bznmh6qs8-jiratui-1.3.0-dist
       Last 25 log lines:
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       >
       > ERROR Missing dependencies:
       >      uv_build<0.10.0,>=0.9.2
```
## Expected Behaviour

jiratui 1.3.0 builds and installs successfully.

## Environment

- nixpkgs channel: nixpkgs-unstable
- Platform: x86_64-linux (Ubuntu WSL with Nix package manager)

I'd be happy to submit a PR for this if helpful.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497091
