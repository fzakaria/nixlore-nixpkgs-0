From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tests.fetchFromBitbucket.withEncodedWhitespaceGit
Date: Thu, 10 Dec 2026 10:20:55 +0000
Message-ID: <600272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600272
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

[tests.fetchFromBitbucket.withEncodedWhitespaceGit hydra jobs are green]() as it is still relevent in the binary cache, but it fails when building with `nix build --rebuild`.

```sh
nix build --rebuild --no-link --print-out-paths -L github:NixOS/nixpkgs/4df7998525a6938cad688c49f34012ce45292a65#tests.fetchFromBitbucket.withEncodedWhitespaceGit
```

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/jobset/nixpkgs/unstable#tabs-jobs

### Relevant log output

```console
nixpkgs_extend_builder on  HEAD (4df7998) [$] 
❯ nix build --no-link --print-out-paths -L -f . tests.fetchFromBitbucket.withEncodedWhitespaceGit --rebuild
withWhitespaceGit-salted> exporting https://bitbucket.org/tetov/fetchbitbucket_tester.git (rev refs/tags/tag%20with%20encoded%20spaces) into /nix/store/3ncyrrs7gmlh3nzh9y9bbshq6xjpyq39-withWhitespaceGit-salted-407m50yi7jln
withWhitespaceGit-salted> Initialized empty Git repository in /nix/store/3ncyrrs7gmlh3nzh9y9bbshq6xjpyq39-withWhitespaceGit-salted-407m50yi7jln/.git/
withWhitespaceGit-salted> remote: This workspace and its contents have been deactivated due to inactivity. Contact your workspace admin to reactivate it and avoid permanent deletion.
withWhitespaceGit-salted> fatal: unable to access 'https://bitbucket.org/tetov/fetchbitbucket_tester.git/': The requested URL returned error: 403
withWhitespaceGit-salted> remote: This workspace and its contents have been deactivated due to inactivity. Contact your workspace admin to reactivate it and avoid permanent deletion.
withWhitespaceGit-salted> fatal: unable to access 'https://bitbucket.org/tetov/fetchbitbucket_tester.git/': The requested URL returned error: 403
withWhitespaceGit-salted> remote: This workspace and its contents have been deactivated due to inactivity. Contact your workspace admin to reactivate it and avoid permanent deletion.
withWhitespaceGit-salted> fatal: unable to access 'https://bitbucket.org/tetov/fetchbitbucket_tester.git/': The requested URL returned error: 403
withWhitespaceGit-salted> ERROR: `git fetch' failed.
withWhitespaceGit-salted> This might be due to the dumb transfer protocol not supporting shallow fetch or no-tag cloning. Trying with `--tags' and without `--depth=1'...
withWhitespaceGit-salted> remote: This workspace and its contents have been deactivated due to inactivity. Contact your workspace admin to reactivate it and avoid permanent deletion.
withWhitespaceGit-salted> fatal: unable to access 'https://bitbucket.org/tetov/fetchbitbucket_tester.git/': The requested URL returned error: 403
withWhitespaceGit-salted> Unable to checkout refs/tags/tag%20with%20encoded%20spaces from https://bitbucket.org/tetov/fetchbitbucket_tester.git.
error: Cannot build '/nix/store/v5b8wacsgz9vaxkxavmw09n2msw4sf2s-withWhitespaceGit-salted-407m50yi7jln.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/3ncyrrs7gmlh3nzh9y9bbshq6xjpyq39-withWhitespaceGit-salted-407m50yi7jln
       Last 13 log lines:
       > exporting https://bitbucket.org/tetov/fetchbitbucket_tester.git (rev refs/tags/tag%20with%20encoded%20spaces) into /nix/store/3ncyrrs7gmlh3nzh9y9bbshq6xjpyq39-withWhitespaceGit-salted-407m50yi7jln
       > Initialized empty Git repository in /nix/store/3ncyrrs7gmlh3nzh9y9bbshq6xjpyq39-withWhitespaceGit-salted-407m50yi7jln/.git/
       > remote: This workspace and its contents have been deactivated due to inactivity. Contact your workspace admin to reactivate it and avoid permanent deletion.
       > fatal: unable to access 'https://bitbucket.org/tetov/fetchbitbucket_tester.git/': The requested URL returned error: 403
       > remote: This workspace and its contents have been deactivated due to inactivity. Contact your workspace admin to reactivate it and avoid permanent deletion.
       > fatal: unable to access 'https://bitbucket.org/tetov/fetchbitbucket_tester.git/': The requested URL returned error: 403
       > remote: This workspace and its contents have been deactivated due to inactivity. Contact your workspace admin to reactivate it and avoid permanent deletion.
       > fatal: unable to access 'https://bitbucket.org/tetov/fetchbitbucket_tester.git/': The requested URL returned error: 403
       > ERROR: `git fetch' failed.
       > This might be due to the dumb transfer protocol not supporting shallow fetch or no-tag cloning. Trying with `--tags' and without `--depth=1'...
       > remote: This workspace and its contents have been deactivated due to inactivity. Contact your workspace admin to reactivate it and avoid permanent deletion.
       > fatal: unable to access 'https://bitbucket.org/tetov/fetchbitbucket_tester.git/': The requested URL returned error: 403
       > Unable to checkout refs/tags/tag%20with%20encoded%20spaces from https://bitbucket.org/tetov/fetchbitbucket_tester.git.
       For full logs, run:
         nix log /nix/store/v5b8wacsgz9vaxkxavmw09n2msw4sf2s-withWhitespaceGit-salted-407m50yi7jln.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.9-cachyos-lto, NixOS, 26.05 (Yarara), 26.05.20261006.b253099`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/rn86w1n361pzvxpapvqn058d8bws44ql-source`

### Notify maintainers

_No response_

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
GitHub: https://github.com/NixOS/nixpkgs/issues/600272
