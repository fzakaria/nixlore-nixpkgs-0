From: "guillaumeautran" <guillaumeautran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: streamlit
Date: Tue, 03 Nov 2026 15:22:12 +0000
Message-ID: <582718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582718
X-GitHub-Login: guillaumeautran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

Build dependency incompatibility for the python package `streamlit`
```
Checking runtime dependencies for streamlit-1.58.0-py3-none-any.whl
  - pillow<13,>=7.1.0 not satisfied by version 13.0.0
```
Step to reproduce:
```
$ nix build nixpkgs/nixos-26.05#legacyPackages.x86_64-linux.streamlit

```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/351228502

### Relevant log output
```console
error: Cannot build '/nix/store/mdgh8ahvi3cvb8dfg8yw1xl3rvb6faxc-python3.13-streamlit-1.58.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8pz622xx20jlzwivvclcgrwqb6cnxaav-python3.13-streamlit-1.58.0
         /nix/store/p84snciv7gqngvwaswvl68lpvpfb557l-python3.13-streamlit-1.58.0-dist
       Last 25 log lines:
       > adding 'streamlit/web/server/starlette/starlette_auth_routes.py'
       > adding 'streamlit/web/server/starlette/starlette_gzip_middleware.py'
       > adding 'streamlit/web/server/starlette/starlette_path_security_middleware.py'
       > adding 'streamlit/web/server/starlette/starlette_routes.py'
       > adding 'streamlit/web/server/starlette/starlette_server.py'
       > adding 'streamlit/web/server/starlette/starlette_server_config.py'
       > adding 'streamlit/web/server/starlette/starlette_static_routes.py'
       > adding 'streamlit/web/server/starlette/starlette_websocket.py'
       > adding 'streamlit-1.58.0.dist-info/METADATA'
       > adding 'streamlit-1.58.0.dist-info/WHEEL'
       > adding 'streamlit-1.58.0.dist-info/entry_points.txt'
       > adding 'streamlit-1.58.0.dist-info/top_level.txt'
       > adding 'streamlit-1.58.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built streamlit-1.58.0-py3-none-any.whl
       > Finished creating a wheel...
       > /build/streamlit-1.58.0/dist /build/streamlit-1.58.0
       > Unpacking to: unpacked/streamlit-1.58.0...OK
       > Repacking wheel as ./streamlit-1.58.0-py3-none-any.whl...OK
       > /build/streamlit-1.58.0
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for streamlit-1.58.0-py3-none-any.whl
       >   - pillow<13,>=7.1.0 not satisfied by version 13.0.0
       For full logs, run:
         nix log /nix/store/mdgh8ahvi3cvb8dfg8yw1xl3rvb6faxc-python3.13-streamlit-1.58.0.drv
```
### Additional context

_No response_

### System metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-142-generic, Ubuntu, 24.04.5 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/x85g4cmcjva68vjxn3wr5j3mabvx0jk4-source`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/582718
