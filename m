From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs-lib/formats: reimplement toml.generate with Rust
Date: Fri, 29 May 2026 18:07:47 +0000
Message-ID: <513796.c4578335578@nixpkgs.nixlore.dev>
In-Reply-To: <513796@nixpkgs.nixlore.dev>
References: <513796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513796#issuecomment-4578335578
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm checking the rebuilds with nixpkgs-review-gha (which is taking a while). So far it's only finished aarch64-darwin, where `tests.writers.data.toml` failed to build.

**`aarch64-darwin` (sandbox = relaxed)**

  :fast_forward: 2 packages marked as broken and skipped:

- kanidmWithSecretProvisioning_1_8
- kanidm_1_8

  :x: 1 package failed to build:

- tests.writers.data.toml

  :white_check_mark: 10 packages built:

- kanidmWithSecretProvisioning_1_10
- kanidmWithSecretProvisioning_1_9
- kanidm_1_10
- kanidm_1_9
- nixfmt-tree
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests
- tests.testers.lycheeLinkCheck.fail
- tests.testers.lycheeLinkCheck.fail-emptyDirectory
- tests.testers.lycheeLinkCheck.ok

---

tests.writers.data.toml
<pre>Checking:
data.toml matches
--- /nix/store/63i03dx8knzrvmkkcm06s9sc6kz6ljr1-data.toml
+++ /nix/store/zd15ql9wczsxdhvslf3b1mbrvkczrmlz-data.toml-expected
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 16        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,23	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/zd15ql9wczsxdhvslf3b1mbrvkczrmlz-data.toml-expected
-: unexpected, at /nix/store/63i03dx8knzrvmkkcm06s9sc6kz6ljr1-data.toml</pre>

EDIT: looks like a known issue with darwin & `testEqualContents`; filestat metadata is not reproducible on darwin. Doesn't seem related to this PR.

EDIT2: the linux builds timed out after 6hrs. Full run here: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/26643573543
