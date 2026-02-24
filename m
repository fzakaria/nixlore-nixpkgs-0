From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mqtt_exporter
Date: Tue, 24 Feb 2026 07:15:34 +0000
Message-ID: <493580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493580
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

Nixpkgs contains `prometheus-client` 0.24.1 but MQTT exporter pins it to https://github.com/kpetremann/mqtt-exporter/blob/0a9db229fc6efd465b6af0e0dc39b6886014575b/requirements/base.txt#L5

I believe we should ask the original project to bump the dependency version. In the meantime we might be able to overwrite the requirements file but I haven't had a chance to give it a try and test that everything works as intended with the newer version of `prometheus-client`

### Steps to reproduce

Run `nix-build . -A mqtt-exporter`  on a recent nixpkgs checkout

### Expected behaviour

The build should succeed

### Screenshots

_No response_

### Relevant log output

```console
> Successfully built mqtt_exporter-1.9.0-py3-none-any.whl
> Finished creating a wheel...
> Finished executing pypaBuildPhase
> Running phase: pythonRuntimeDepsCheckHook
> Executing pythonRuntimeDepsCheck
> Checking runtime dependencies for mqtt_exporter-1.9.0-py3-none-any.whl
>   - prometheus-client==0.22.1 not satisfied by version 0.24.1
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.68, NixOS, 26.05 (Yarara), 26.05.20260211.ec7c70d-patched`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/0hxg06dwld1rqiyn16hg01vpk8hbqvc8-source`

### Notify maintainers

@fabaff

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493580
