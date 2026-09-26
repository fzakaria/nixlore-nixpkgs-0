From: "Gabgobie" <Gabgobie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: samba4Full: is not full (missing clustering support)
Date: Sat, 26 Sep 2026 00:22:31 +0000
Message-ID: <533147.c5841461823@nixpkgs.nixlore.dev>
In-Reply-To: <533147@nixpkgs.nixlore.dev>
References: <533147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533147#issuecomment-5841461823
X-GitHub-Login: Gabgobie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today, I wanted to finally try my hand at writing the necessary patch myself.
Unfortunately, I cannot build it with `nix build .#samba4Full` because `python3.12-inline-snapshot-0.34.2` fails three of its tests on `master` and the build process aborts after that.

To make sure this isn't caused by my changes I `git checkout master`ed and tried to build from there with the same result.

P.S.: Waiting 4-5 min for those tests to fail is less than fun and to my understanding there is no flag to skip the check or tolerate the fail.

```
nix build .#samba4Full
error: Cannot build '/nix/store/gv35cb350hcldi257cdfliggic65zy5a-python3.12-inline-snapshot-0.34.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/nxli64vhhl58wqgbnbwkv6fszcrggyap-python3.12-inline-snapshot-0.34.2-dist
         /nix/store/x7xpjr3qxbymhd3b6l9idccbfnckb7cy-python3.12-inline-snapshot-0.34.2
       Last 25 log lines:
       >             assert 5 == snapshot(5)
       >
       >             assert Vector(1, 2) == snapshot(Vector(1, 2))
       >         ```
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
       > ====== 3 failed, 1402 passed, 7 skipped, 8 warnings in 243.63s (0:04:03) =======
       For full logs, run:
         nix log /nix/store/gv35cb350hcldi257cdfliggic65zy5a-python3.12-inline-snapshot-0.34.2.drv
error: Cannot build '/nix/store/l5xrll8lin72r7phc16sm5n8k6148ka5-python3.12-openai-2.53.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bg6vbhxx24lx2j6s8j6jvrm8z2dgc2yw-python3.12-openai-2.53.0
         /nix/store/q5346wi82spj7kv8a1c7w54c6mh3c67w-python3.12-openai-2.53.0-dist
error: Cannot build '/nix/store/4qb54ymigv25qv5q4jc05ym659pwprix-python3.12-sqlframe-3.46.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/r8p8dshs7i0q8g3r7x30izqnjh8ib68a-python3.12-sqlframe-3.46.2-dist
         /nix/store/rxwcnz50b6z26v64zcx0ki94lk9slgzr-python3.12-sqlframe-3.46.2
error: Cannot build '/nix/store/bli1f4fcadps46axghvrvp3jklxdywxr-python3.12-narwhals-2.23.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6qmxrg67wzmbvcw0145fx99yd5vry1ym-python3.12-narwhals-2.23.0
         /nix/store/mcmg3cqqvsp94m4c999ma4zd0pl5z3dv-python3.12-narwhals-2.23.0-dist
error: Cannot build '/nix/store/4sjhbq8vxl4az0jac8bg0f4wznydd6c7-python3-3.12.14-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/arr50c06vq5cazydj87jqqlj59w3bi4z-python3-3.12.14-env
error: Cannot build '/nix/store/iki2izjmjn01jkkpyki52h027zs5mx8l-ceph-20.2.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8fp09apxi0avszxyd4jk79y6z8cyvmaw-ceph-20.2.3
         /nix/store/cgd4ippw0y3f4fki7djg56ffbpmsfsn6-ceph-20.2.3-man
         /nix/store/g7plch6hgjk8wzrg0q9da4pmkrrqmaz1-ceph-20.2.3-doc
         /nix/store/k69qzm6jhlwqz6p9xh39aryqdvw0kihb-ceph-20.2.3-client
         /nix/store/sdhs5ac39544gpxpifzkn5kj0b3c34iv-ceph-20.2.3-dev
         /nix/store/wiyrkppackcfvxzka84m4c4jbdj532am-ceph-20.2.3-lib
error: Cannot build '/nix/store/nj5655pznhl8v9h0qbb8mld5xybqzxry-samba-4.23.10.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f0rjzsq23kxxann3b0b3jy8bn1agnfzf-samba-4.23.10-man
         /nix/store/n216q8bl95241zfzqxqks6a3fgfcaxvc-samba-4.23.10
         /nix/store/xrdrm72ik4j39spdvlbhrm5jfjjr2qfc-samba-4.23.10-dev
```

P.P.S.: What the duck is openai doing in those logs?

---

Edit: Should be fixed by #560020 from staging
