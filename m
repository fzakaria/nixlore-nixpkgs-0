From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `buildPython*`: Document arguments unable to reference directly from `finalAttrs`
Date: Mon, 05 Jan 2026 01:13:44 +0000
Message-ID: <477007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477007
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/NixOS/nixpkgs/pull/476981

While migrating my python packages to the new finalAttrs pattern, i encountering the following issue:

```nix
buildPythonPackage (finalAttrs: {
  pname = "aerosandbox";
  version = "4.2.8";
  format = "wheel";

  src = fetchPypi {
    pname = "AeroSandbox";
    inherit (finalAttrs) version format;

    python = "py3";
    dist = "py3";
    hash = "sha256-+rrZzaBWyc9a20bUlsB0iDqYkn+ldlKT0lFfCy2yeXk=";
  };

 # ...
})
```

fails to biuld:
```
       error: attribute 'format' missing
       at /home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/aerosandbox/default.nix:24:34:
           23|     pname = "AeroSandbox";
           24|     inherit (finalAttrs) version format;
             |                                  ^
           25|
```

~~This seems to be related to the attributes listed in `excludeDrvArgNames`, because i have a similar issue with `shiny` and `optional-dependencies`.~~

**Edit**:
> This affects attributes such as `format` or `optional-dpenendencies`
> I seems that it might be something different than `excludeDrvArgNames`

- https://github.com/NixOS/nixpkgs/pull/271387/changes#diff-c263b18f23de7c1f00ed846783c3b977718aae8cdfdd89fc82adcf365d1d8bebR107-R120

~~Are attributes listed as string in `excludeDrvArgNames` not accessible using `finalAttrs.${attr-name}`?~~

For theses attributes should i use:
- `(finalAttrs: rec { ... })`
- `finalAttrs.finalPackages.${attr}`
- wait for a fix?

@ShamrockLee

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477007
