From: "AcidDemon" <AcidDemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lynis: Package version (3.1.6) doesnt match actual program version (3.1.5)
Date: Sun, 18 Jan 2026 13:29:04 +0000
Message-ID: <481309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481309
X-GitHub-Login: AcidDemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The lynis package metadata claims version 3.1.6, but the actual PROGRAM_VERSION inside the script is still 3.1.5.

### Steps to reproduce

````nix
# Check nix package version
nix eval nixpkgs#lynis.version
# Returns: "3.1.6"

# Check actual program version
lynis --version
# Returns: 3.1.5

# Verify in source
grep "PROGRAM_VERSION" $(nix path-info nixpkgs#lynis)/libexec/lynis
# Returns: PROGRAM_VERSION="3.1.5"
````

### Expected behaviour

Package version and PROGRAM_VERSION in the script should match

### Screenshots

_No response_

### Relevant log output

```console
nix eval nixpkgs#lynis.version
"3.1.6"

lynis --version
3.1.5

grep "PROGRAM_VERSION" $(nix path-info nixpkgs#lynis)/libexec/lynis
    PROGRAM_VERSION="3.1.5"
    PROGRAM_AC=$(echo ${PROGRAM_VERSION} | awk '{ print $1 }' | sed 's/[.]//g')
        printf "\n${WHITE}[ ${PROGRAM_NAME} ${PROGRAM_VERSION} ]${NORMAL}\n\n################################################################################\n  ${PROGRAM_LICENSE}\n\n  ${PROGRAM_COPYRIGHT}\n  ${PROGRAM_EXTRAINFO}\n################################################################################\n\n"
    if [ ${LOGTEXT} -eq 1 ]; then echo "${CDATE} Starting ${PROGRAM_NAME} ${PROGRAM_VERSION} with PID ${OURPID}, build date ${PROGRAM_RELEASE_DATE}" > ${LOGFILE}; fi
    Report "lynis_version=${PROGRAM_VERSION}"
        echo "  Program version:           ${PROGRAM_VERSION}"
    LogText "Program version:           ${PROGRAM_VERSION}"
    LogText "${PROGRAM_NAME} ${PROGRAM_VERSION}"
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.64, NixOS, 26.05 (Yarara), 26.05.20260116.e4bae1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/kfcxqcxb9hcq6x33sg4cmwakbb1ifwg9-source`

### Notify maintainers

@ryneeverett 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/481309
