From: "bomba5" <bomba5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchurl: downloads with `curlOpts = "--data ..."` fail with curl 8.23.0 ("HTTP upload cannot be resumed")
Date: Thu, 29 Oct 2026 09:22:35 +0000
Message-ID: <580434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580434
X-GitHub-Login: bomba5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since curl 8.23.0 reached `release-26.05` (backport #574255), any `fetchurl` that passes POST data through `curlOpts` fails. The fetchurl builder always adds `--continue-at -` (and `-C -` on the download call), and curl 8.23.0 rejects a resume together with `--data`:
```
trying https://www.segger.com/downloads/jlink/JLink_Linux_V874_x86_64.tgz
curl: (43) HTTP upload cannot be resumed
error checking the existence of https://tarballs.nixos.org//sha256-7Ny7G0DXhYTf6MYLmEUT7meYPNMrGLPDdvrVuYyETWA=:
error: cannot download JLink_Linux_V874_x86_64.tgz from any mirror
```
`segger-jlink` is one affected package (`curlOpts = "--data accept_license_agreement=accepted"`); it fails whenever its source tarball is not already in the store.

### Steps to reproduce

On `nixos-26.05` (08d3a97):
```
NIXPKGS_ALLOW_UNFREE=1 nix-build '<nixpkgs>' -A segger-jlink.src --arg config '{ segger-jlink.acceptLicense = true; }'
```
Minimal, curl only:
```
curl --continue-at - --data a=b -o out https://httpbin.org/post   # curl 8.23.0: exit 43; curl 8.22.0: exit 0
```
### Expected behaviour

The source downloads as it did with curl 8.22.0.

### Notes

- `pkgs/build-support/fetchurl/builder.sh` and `segger-jlink/package.nix` are unchanged between the two revisions; only curl moved (8.22.0 -> 8.23.0).
- master is still on curl 8.22.0, but staging and staging-next carry 8.23.0, so master will hit this next.
- Possible fixes: drop `--continue-at -` / `-C -` in the builder when `curlOpts` carries `--data`/`-d`, or let a fetcher opt out of resuming.

### Metadata

- nixpkgs: release-26.05 / nixos-26.05 08d3a97
- curl: 8.23.0
- system: x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580434
