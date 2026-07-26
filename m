From: "korrat" <korrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/paperless: Startup error when passwordFile is unset
Date: Sun, 26 Jul 2026 10:32:05 +0000
Message-ID: <545905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545905
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When trying to set up paperless while leaving the `passwordFile` option unset, the `paperless-scheduler` fails to start due to `PAPERLESS_ADMIN_PASSWORD` being unset.

### Steps to reproduce

1. Configure paperless
   ```
   services.paperless = {
     configureTika = true;
     enable = true;

     settings = {
       PAPERLESS_AUTO_LOGIN_USERNAME = "korrat";
       PAPERLESS_OCR_LANGUAGE = "deu+eng";
     };
   }
   ```
1. Activate the new configuration

Activating the configuration fails.

### Expected behaviour

The configuration activates successfully, and paperless starts without any users.

### Screenshots

_No response_

### Relevant log output

```console
paperless-scheduler-pre-start[31208]: /nix/store/pm4ssvzqhp1kas83lvlfr5s80r3cnc1q-unit-script-paperless-scheduler-pre-start/bin/paperless-scheduler-pre-start: line 36: PAPERLESS_ADMIN_PASSWORD: unbound variable
```

### Additional context

Full pre-start script:

```bash
#!/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash
set -o errexit
set -o nounset
set -o pipefail

export PATH="$PATH"

  # remove old papaerless-manage symlink
  # TODO: drop with NixOS 25.11
  [[ -L '/var/lib/paperless/paperless-manage' ]] && rm '/var/lib/paperless/paperless-manage'

  # Auto-migrate on first run or if the package has changed
  versionFile="/var/lib/paperless/src-version"
  version=$(cat "$versionFile" 2>/dev/null || echo 0)

  if [[ $version != 2.20.15 ]]; then
    /nix/store/s96s62abc1mgkspls3ky42bjff6syirh-paperless-ngx-2.20.15/bin/paperless-ngx migrate

    # Parse old version string format for backwards compatibility
    version=$(echo "$version" | grep -ohP '[^-]+$')

    versionLessThan() {
      target=$1
      [[ $({ echo "$version"; echo "$target"; } | sort -V | head -1) != "$target" ]]
    }

    if versionLessThan 1.12.0; then
      # Reindex documents as mentioned in https://github.com/paperless-ngx/paperless-ngx/releases/tag/v1.12.1
      echo "Reindexing documents, to allow searching old comments. Required after the 1.12.x upgrade."
      /nix/store/s96s62abc1mgkspls3ky42bjff6syirh-paperless-ngx-2.20.15/bin/paperless-ngx document_index reindex
    fi

  echo 2.20.15 > "$versionFile"
fi

if false || [[ -n $PAPERLESS_ADMIN_PASSWORD ]]; then
  export PAPERLESS_ADMIN_USER="${PAPERLESS_ADMIN_USER:-admin}"
  if [[ -e $CREDENTIALS_DIRECTORY/PAPERLESS_ADMIN_PASSWORD ]]; then
    PAPERLESS_ADMIN_PASSWORD=$(cat "$CREDENTIALS_DIRECTORY/PAPERLESS_ADMIN_PASSWORD")
    export PAPERLESS_ADMIN_PASSWORD
  fi
  superuserState="$PAPERLESS_ADMIN_USER:$PAPERLESS_ADMIN_PASSWORD"
  superuserStateFile="/var/lib/paperless/superuser-state"

  if [[ $(cat "$superuserStateFile" 2>/dev/null) != "$superuserState" ]]; then
    /nix/store/s96s62abc1mgkspls3ky42bjff6syirh-paperless-ngx-2.20.15/bin/paperless-ngx manage_superuser
    echo "$superuserState" > "$superuserStateFile"
  fi
fi
```

The failing script starts with `set -o nounset`, which seems to cause the issue. Instead, the variable should be checked with `[[ -n ${PAPERLESS_ADMIN_USER-} ]]` or similar in line 36.

For now, I've set an empty password, which avoids the issue without creating the user.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260718.61b7c44`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/d1qrs4cfnhmkhkripp32pyn64c8ldjzq-source`



### Notify maintainers

@leona-ya 
@SuperSandro2000 
@erikarvstedt 
@Atemu
@ctheune 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/545905
