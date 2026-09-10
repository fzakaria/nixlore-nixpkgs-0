From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ceph
Date: Thu, 10 Sep 2026 17:15:22 +0000
Message-ID: <561956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561956
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

3. create a system with `ceph` as dependency
2. `nix flake update`
3. try `nixos-rebuild switch`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/344989821

### Relevant log output

```console
building the system configuration...
error: Cannot build '/nix/store/plbagir6kidhgajahzggscf0dm95x315-python3.12-inline-snapshot-0.34.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8f601nmgx1a5vvvvm77nxsmcd99gq8k3-python3.12-inline-snapshot-0.34.2-dist
         /nix/store/9qi9j3i3l5xlvqzvv414ggp23n079csc-python3.12-inline-snapshot-0.34.2
       Last 25 log lines:
       >             assert 5 == snapshot(5)
       >
       >             assert Vector(1, 2) == snapshot(Vector(1, 2))
       >         
       >
       >
       >     The approval of this type of changes is easier, because the update category assures that the value has not changed.
       >
       >     The goal of inline-snapshot is to generate the values for you in the correct format so that no manual editing is required.
       >     This improves your productivity and saves time.
       >     Keep in mind that any changes you make to your snapshots will likely need to be redone if your program's behaviour (and expected values) change.
       >     Inline-snapshot uses the *update* category to let you know when it has a different opinion than you about how the code should look.
       >     You can agree with inline-snapshot and accept the changes or you can use one of the following options to tell inline-snapshot what the code should look like:
       >
       >     1. change the `__repr__` implementation of your object or use [customize repr](customize_repr.md) if the class is not part of your codebase.
       >
       >     2. define a [format-command](configuration.md#format-command) if another tool has a different opinion about how your code should look. Inline-snapshot will apply this formatting before reporting an update.
       >
       >     3. inline-snapshot manages everything within `snapshot(...)`, but you can take control by using [Is()](eq_snapshot.md#is) in cases where you want to use custom code (like local variables) in your snapshots.
       >
       >     4. you can also open an [issue](https://github.com/15r10nk/inline-snapshot/issues?q=is%3Aissue%20state%3Aopen%20label%3Aupdate_related) if you have a specific problem with the way inline-snapshot generates the code.
       >
       >     !!! note
       >         [#177](https://github.com/15r10nk/inline-snapshot/issues/177) will give the developer more control about how snapshots are created. *update* will then become much more useful.
       > ====== 3 failed, 1402 passed, 7 skipped, 32 warnings in 123.85s (0:02:03) ======
       For full logs, run:
         nix log /nix/store/plbagir6kidhgajahzggscf0dm95x315-python3.12-inline-snapshot-0.34.2.drv
error: Cannot build '/nix/store/r3bmq1viwqhcwi352b9z69fzsnigkx2q-python3.12-openai-2.53.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/idjraxpkk0qqspp6dz0x2xz6401fgvkk-python3.12-openai-2.53.0
         /nix/store/sxvl723c4mr1722gikn3yki973bnm94s-python3.12-openai-2.53.0-dist
error: Cannot build '/nix/store/paspnwma3aragyrpw1xbgb47cbd34r4k-python3.12-sqlframe-3.46.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/25lrnq8smi4n724802k9mc23ivq0jy67-python3.12-sqlframe-3.46.2-dist
         /nix/store/idpcrvmcwwyw049735syqg93nd3zvq33-python3.12-sqlframe-3.46.2
error: Cannot build '/nix/store/5i66mm4yvs6mmp24pl88zb3m386y55s4-python3.12-narwhals-2.23.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/32wzcsppg5d4k1zvms8n8br55yghz5vh-python3.12-narwhals-2.23.0-dist
         /nix/store/dwwc003isr5x7jw1anrxpr1p965vk5dk-python3.12-narwhals-2.23.0
error: Cannot build '/nix/store/8k2ga8714pm3qjsablkxilbgf4n9m5x1-python3-3.12.14-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/a6fyxdqfky9ghqfs343a5sjffypqzirf-python3-3.12.14-env
error: Cannot build '/nix/store/71lz376r2ii16rs9i1vk2ckpqnn3jli0-ceph-20.2.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/09fad5marxd39y1lg2yhqaayjwqw7jl1-ceph-20.2.3
         /nix/store/28p708gw8cz2iy8rf11818fc48zjx37c-ceph-20.2.3-client
         /nix/store/62vl5frk9chclqzfqw7pxydjb796l8il-ceph-20.2.3-doc
         /nix/store/aay136miq5a7233whi34rkmwcbfwg5fw-ceph-20.2.3-lib
         /nix/store/k8dsvdqdxka36zvk1ds710yb96x2j9mx-ceph-20.2.3-man
         /nix/store/r247i6gld7sxyz4gx8pgkj06k420gmwc-ceph-20.2.3-dev
error: Cannot build '/nix/store/0imdlpcz97z0s1cmv7k992bg3rw6v7q5-samba-4.23.10.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/62iyfq3wbzkg9ny74z1imgd7y3lmslwy-samba-4.23.10-man
         /nix/store/hs8a9h75vnrgc4m83w00k9pli4i3fiqc-samba-4.23.10-dev
         /nix/store/i04z5yz9pbhsa2ia3fw2vs5rp7imwycy-samba-4.23.10
error: Cannot build '/nix/store/0imdlpcz97z0s1cmv7k992bg3rw6v7q5-samba-4.23.10.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/62iyfq3wbzkg9ny74z1imgd7y3lmslwy-samba-4.23.10-man
         /nix/store/hs8a9h75vnrgc4m83w00k9pli4i3fiqc-samba-4.23.10-dev
         /nix/store/i04z5yz9pbhsa2ia3fw2vs5rp7imwycy-samba-4.23.10
error: Cannot build '/nix/store/fwy236fhby476rf0n63pban3di3fyisf-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0z5rm4il6ray81jm9zjjj8iaxv3rwrkx-system-path
error: Cannot build '/nix/store/bws7nx95kxjkdpvxzg0h6hh8fsip9zm4-unit-samba-nmbd.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/yjv3kx9bvdrzljbc3nhzvi3xbz4zqcr5-unit-samba-nmbd.service
error: Cannot build '/nix/store/42dv8pd0i4i7qn8q7s9cc6412nydb17d-nixos-system-kaeru-26.11.20260910.8ce4ef6.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/k78q2bq9gdz3lc7y44fx4p3sp8ya0cc7-nixos-system-kaeru-26.11.20260910.8ce4ef6
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."kaeru".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.42, NixOS, 26.11 (Zokor), 26.11.20260805.b7c2ada`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.1`
 - nixpkgs: `/nix/store/1dffznc7fgw6xnzssy1h4waxz63i11qa-source`


### Notify maintainers

@adevress
@alexanderkjeldaas
@johanot
@krav
@nh2
@benaryorg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/561956
