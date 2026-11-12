From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: disable broken tests on Darwin
Date: Thu, 12 Nov 2026 18:25:23 +0000
Message-ID: <587299.c6832271019@nixpkgs.nixlore.dev>
In-Reply-To: <587299@nixpkgs.nixlore.dev>
References: <587299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587299#issuecomment-6832271019
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587299 --checkout commit`
Commit: `c7555748eecd4d8088bbdc0ae4233a97991caa1c`

---
### `aarch64-darwin`

  ⏩ 3 packages blacklisted:

- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml

  ❌ 7 packages failed to build:

- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions

  ✅ 25 packages built:

- diffoscopeMinimal
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- diffoscope
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.check-output

---

Error logs: `aarch64-darwin`

tests.replaceVars.replaceVarsWith.succeeds
<pre>│ │ │ @@ -1,7 +1,7 @@
│ │ │
│ │ │    Size: 218       	Blocks: 8          IO Block: 4096   regular file
│ │ │ +Device: 1,15	Access: (0555/-r-xr-xr-x)  Uid: (    0/    root)   Gid: (30000/  nixbld)
│ │ │ -Device: 1,15	Access: (0555/-r-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ │ │
│ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ ├── stat {}
│ │ @@ -1,7 +1,7 @@
│ │
│ │    Size: 96        	Blocks: 0          IO Block: 4096   directory
│ │ -Device: 1,15	Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ │ +Device: 1,15	Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (30000/  nixbld)
│ │
│ │  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/w5h2jam4h0a6f5gyr12n5m3qpwhxxc8g-expected
-: unexpected, at /nix/store/yk1ak9662c3pf1darx4ps0yacn50r8f4-source.txt</pre>

tests.replaceVars.replaceVarsWith.succeeds-with-exemption
<pre>│ │ │ @@ -1,7 +1,7 @@
│ │ │
│ │ │    Size: 216       	Blocks: 8          IO Block: 4096   regular file
│ │ │ +Device: 1,15	Access: (0555/-r-xr-xr-x)  Uid: (    0/    root)   Gid: (30000/  nixbld)
│ │ │ -Device: 1,15	Access: (0555/-r-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ │ │
│ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ ├── stat {}
│ │ @@ -1,7 +1,7 @@
│ │
│ │    Size: 96        	Blocks: 0          IO Block: 4096   directory
│ │ -Device: 1,15	Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ │ +Device: 1,15	Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (30000/  nixbld)
│ │
│ │  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/i270vnpa9nkl36y80yhb16mpfj6lwlb5-expected
-: unexpected, at /nix/store/wvx4ylv34mrz3ccmfabhia567q2g7zci-source.txt</pre>

tests.substitute.legacySingleArg
<pre>Checking:
substitute-single-arg
--- /nix/store/hbfvc9fyzi91a5w3pcbzyzr47kzd0gw2-z3rsccfgmcy73fx7jld12qqcmavpwkcj-source
+++ /nix/store/x1g59ca21f4dkxgmjc70z79m57094l3c-expected
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 12        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,15	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,15	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (30000/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/x1g59ca21f4dkxgmjc70z79m57094l3c-expected
-: unexpected, at /nix/store/hbfvc9fyzi91a5w3pcbzyzr47kzd0gw2-z3rsccfgmcy73fx7jld12qqcmavpwkcj-source</pre>

tests.substitute.legacySingleReplace
<pre>Checking:
substitute-single-replace
--- /nix/store/cfx5callimdsxdvrl4d4fdz58v61dpxw-z3rsccfgmcy73fx7jld12qqcmavpwkcj-source
+++ /nix/store/mhd0hwxpmrjs6rw3xwz8g6qms3z9p81f-expected
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 12        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,15	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,15	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (30000/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/mhd0hwxpmrjs6rw3xwz8g6qms3z9p81f-expected
-: unexpected, at /nix/store/cfx5callimdsxdvrl4d4fdz58v61dpxw-z3rsccfgmcy73fx7jld12qqcmavpwkcj-source</pre>

tests.substitute.legacyString
<pre>Checking:
substitute-string
--- /nix/store/hl79iy3hc0a02kg87kpbs6fx42ka9h2f-z3rsccfgmcy73fx7jld12qqcmavpwkcj-source
+++ /nix/store/plpfxcka4cg45mafww4cvn0wwv503d1s-expected
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 14        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,15	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,15	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (30000/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/plpfxcka4cg45mafww4cvn0wwv503d1s-expected
-: unexpected, at /nix/store/hl79iy3hc0a02kg87kpbs6fx42ka9h2f-z3rsccfgmcy73fx7jld12qqcmavpwkcj-source</pre>

tests.substitute.legacyVar
<pre>Checking:
substitute-var
--- /nix/store/6gbxm3wyxj89qpc9cs2qsfhjhx18wnvf-peter
+++ /nix/store/dq9rc4isp735av9hvy6nk9yv9wd0zgky-expected
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 10        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,15	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,15	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (30000/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/dq9rc4isp735av9hvy6nk9yv9wd0zgky-expected
-: unexpected, at /nix/store/6gbxm3wyxj89qpc9cs2qsfhjhx18wnvf-peter</pre>

tests.substitute.substitutions
<pre>Checking:
substitutions-spaces
--- /nix/store/1mgrmc8idk5p3bv4x04r6jp943f4lcah-z3rsccfgmcy73fx7jld12qqcmavpwkcj-source
+++ /nix/store/dq9rc4isp735av9hvy6nk9yv9wd0zgky-expected
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 10        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,15	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,15	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (30000/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/dq9rc4isp735av9hvy6nk9yv9wd0zgky-expected
-: unexpected, at /nix/store/1mgrmc8idk5p3bv4x04r6jp943f4lcah-z3rsccfgmcy73fx7jld12qqcmavpwkcj-source</pre>
