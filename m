From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/security/acme: use environmentFile for ACME external account binding (EAB)
Date: Wed, 28 Oct 2026 17:03:33 +0000
Message-ID: <580130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580130
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When using ACME with external account binding, there is an additional secret that is needed to issue the first certificate (really, to create the ACME account with the provider) that is not needed for renewals. However, the module requires that the environment file be present all the time. My initial expectation was that I would be able to prefix the path with a `-` to tell systemd that it is optional, but this is rejected by the module system's type checking.

### Steps to reproduce

Set `security.acme.defaults.environmentFile = "-/run/acme_eab.env"`.

### Expected behaviour

The environment file will be loaded if it is present and ignored if it is missing.

### Screenshots

_No response_

### Relevant log output

```console
error:
       … while calling the 'head' builtin
         at /nix/store/640irzgl08asrnjly4dspdbx8lz3cvqr-source/lib/attrsets.nix:1717:13:
         1716|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1717|             head values
             |             ^
         1718|           else

       … while evaluating the attribute 'value'
         at /nix/store/640irzgl08asrnjly4dspdbx8lz3cvqr-source/lib/modules.nix:1167:7:
         1166|     // {
         1167|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1168|       inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: A definition for option `security.acme.defaults.environmentFile' is not of type `null or absolute path'. Definition values:
       - In `/nix/store/farj6wi9568c2q1hgi33llbfll9419d6-source/src/nix/hive/eval.nix': "-/run/acme_eab.env"
```

### Additional context

I noticed that the documentation around the `environmentFile` option assumes that it's being used to pass credentials for DNS-based ACME challenges, which are needed all the time. Maybe EAB isn't actually a supported configuration? Maybe there's some other option that I'm missing?

I've worked around the problem for now by putting the EAB credentials into agenix so that they are always available, but that's unnecessary, and I'd prefer not to do it.

If you would prefer, I would be willing to modify the module and open a PR after the team decides what the proper approach is.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.57, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/640irzgl08asrnjly4dspdbx8lz3cvqr-source`

### Notify maintainers

@NixOS/acme 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580130
