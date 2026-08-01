From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: duplicity: needs cleanup
Date: Sat, 01 Aug 2026 23:57:10 +0000
Message-ID: <548265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548265
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood `duplicity` is listed within the tracking issue for `pyproject` migration. However, when trying to update it, i ran into a wall.

### Build requirements
```
ERROR Unmet dependencies (checked against /nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/bin/python3.14):
        pip>=24.0
                wanted: >=24.0
                found: not installed
        pipx>=1.5
                wanted: >=1.5
                found: not installed
```

### Missing runtime dependencies
```
Checking runtime dependencies for duplicity-3.0.7-cp314-cp314-linux_x86_64.whl
  - python-gettext not installed
  - azure-storage-blob not installed
  - boxsdk not installed
  - dropbox not installed
  - gdata-python3 not installed
  - google-api-python-client not installed
  - google-auth-oauthlib not installed
  - httplib2 not installed
  - pysocks not installed
  - jottalib not installed
  - keyring not installed
  - lxml not installed
  - mediafire not installed
  - megatools not installed
  - psutil not installed
  - pydrive2 not installed
  - pyrax not installed
  - python-swiftclient not installed
  - requests-oauthlib not installed
```

I think that overall, the derivation would benefit a lot from a modernization.
- replace `python.pkgs` with `python3Packages`
- use `finalAttrs` to remove `self`
- investigate `pythonPath`
- triage of `nativeBuildInputs`
- update to `3.10`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/548265
