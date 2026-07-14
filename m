From: "NikoPit" <NikoPit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: modrinth-app
Date: Tue, 14 Jul 2026 10:45:48 +0000
Message-ID: <541756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541756
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Add `modrinth-app` to `home.packages`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
modrinth-app> building '/nix/store/06ri0fyxjdw154y9yw5qvirglxs9phj9-modrinth-app-0.15.7.drv'
modrinth-app> /nix/store/xay14c4fjr9h6j29p6lnxgb673yglh2d-wrap-gapps-hook/nix-support/setup-hook: line 67: wrapGAppsHookHasRunForOutput: bad array subscript
error: Cannot build '/nix/store/06ri0fyxjdw154y9yw5qvirglxs9phj9-modrinth-app-0.15.7.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/ji2dm9989xgw73cbq2cfhiyyn3lqjz64-modrinth-app-0.15.7
       Last 1 log lines:
       > /nix/store/xay14c4fjr9h6j29p6lnxgb673yglh2d-wrap-gapps-hook/nix-support/setup-hook: line 67: wrapGAppsHookHasRunForOutput: bad array subscript
       For full logs, run:
         nix log /nix/store/06ri0fyxjdw154y9yw5qvirglxs9phj9-modrinth-app-0.15.7.drv
error: Cannot build '/nix/store/y0kdbs22m77sa51fa5naf27rmxigfijj-home-manager-path.drv'.
```

### Additional context

When searching for `modrinth-app` on hydra, this shows up:

```
500 Internal Server Error
DBIx::Class::Storage::DBI::_dbh_execute(): DBI Exception: DBD::Pg::st execute failed: ERROR: canceling statement due to statement timeout [for Statement "SELECT me.id, me.finished, me.timestamp, me.jobset_id, me.job, me.nixname, me.description, me.drvpath, me.system, me.license, me.homepage, me.maintainers, me.maxsilent, me.timeout, me.ischannel, me.iscurrent, me.priority, me.globalpriority, me.starttime, me.stoptime, me.iscachedbuild, me.buildstatus, me.size, me.closuresize, me.releasename, me.keep, me.notificationpendingsince FROM builds me LEFT JOIN buildoutputs buildoutputs ON buildoutputs.build = me.id WHERE ( buildoutputs.path ILIKE ? ) ORDER BY id desc LIMIT ?" with ParamValues: 1='%modrinth-app%', 2='10'] at /nix/store/x10bh9qfkylp58rngwx7apd5nyx79664-hydra-0.1.20260709.5d83743/libexec/hydra/lib/Hydra/Controller/Root.pm line 530
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260711.e7a3ca8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/xqn9dl7vvji4mmp8h57xc39p2dp752vx-source`

### Notify maintainers

@getchoo
@Hythera
@encode42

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
GitHub: https://github.com/NixOS/nixpkgs/issues/541756
