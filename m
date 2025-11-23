From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/oh-my-zsh: Build failure with customPkgs
Date: Sun, 23 Nov 2025 17:40:13 +0000
Message-ID: <464329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464329
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Recently, builds have started failing with:
```
saya% nix build ~/nixos#nixosConfigurations.testcase.config.system.build.etc --override-input nixpkgs ~/dev/nixpkgs -j4
warning: Git tree '/home/svein/nixos' has uncommitted changes
warning: not writing modified lock file of flake 'git+file:///home/svein/nixos':
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/89c2b23' (2025-11-17)
  → 'git+file:///home/svein/dev/nixpkgs?rev=336c85c7f604c90e607c98eff19e999d8dad7d30' (2025-11-23)
warning: Using 'builtins.toFile' to create a file named 'options.json' that references the store path '/nix/store/qvnxzjk3sqj88h94ivj39yfby55q623a-source' without a proper context. The resulting file will not have a correct store reference, so this is unreliable and may stop working in the future.
error: Cannot build '/nix/store/8ws703rwliqvxipwx3ci64kn6lfkqsy1-zsh-completions-env.drv'.
       Reason: builder failed with exit code 255.
       Output paths:
         /nix/store/5b25cr0rj8bhbgdngksic009vsixh8l9-zsh-completions-env
       Last 1 log lines:
       > pkgs.buildEnv error: Can't use string ("/share/zsh/site-functions") as an ARRAY ref while "strict refs" in use at /nix/store/4z0grds97rmripxps6b0kby1fr3g35cp-builder.pl line 18.
       For full logs, run:
         nix log /nix/store/8ws703rwliqvxipwx3ci64kn6lfkqsy1-zsh-completions-env.drv
error: Cannot build '/nix/store/84im8711cank04jl0fzzcmacjaazq6x5-oh-my-zsh-custom.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/s2kxfhh0jfd8jiw8kw7m6kq7vri7imf1-oh-my-zsh-custom
error: Cannot build '/nix/store/vdgkh700kj5yp9rldg76imhkjkknqjb7-etc-zshrc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5fwpadsv6p353zhjjzh83fws6yzdy4xd-etc-zshrc
error: Cannot build '/nix/store/bdlx03vi4pxp81a5r14hzf1wrgc6x1qs-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xz97y74fik1c0g75db4glslazc42grfc-etc
saya% 
```
(Same error on most recent master)

I'm pretty sure the bug is in oh-my-zsh.nix, inasmuch as "pathsToLink" should be an array, not a single string.

### Steps to reproduce

Adding any entry to programs.zsh.ohMyZsh.customPkgs should trigger the failure, but for a more concrete example try https://github.com/Baughn/machine-config/blob/master/modules/zsh.nix.

### Expected behaviour

NixOS should have continued working

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I narrowed down the cause to a recent change...
```
saya% uv run main.py bisect "nix build ~/nixos#nixosConfigurations.testcase.config.system.build.etc --override-input nixpkgs {nixpkgs} -j4" "share/zsh/site-functions"
Found 11114 Hydra commits to bisect over

=== Phase 1: Verifying failure on latest Hydra commit ===
Fetching latest changes from remote...
Testing newest Hydra commit (050e09e)...
Confirmed: latest commit fails with target error

=== Phase 2: Finding a good commit (exponential backoff) ===
  Testing commit 050e09e (index 11113, step 1)... bad
  Testing commit 117cc7f (index 11112, step 2)... bad
  Testing commit 50a96ed (index 11110, step 4)... bad
  Testing commit ae814fd (index 11106, step 8)... good
Found good commit: ae814fd (index 11106)

=== Phase 3: Bisecting over 6 Hydra commits ===
  Testing c5ae371 (6 commits remaining)... bad
  Testing b6a8526 (2 commits remaining)... good
  Testing 9da7f1c (1 commits remaining)... good
Narrowed to: 9da7f1c (good) -> c5ae371 (bad)

=== Phase 4: Git bisect between Hydra commits ===
  Git bisecting 2226 commits between Hydra evals...
running '/tmp/tmp86ost7xs.sh'
Bisecting: 555 revisions left to test after this (roughly 9 steps)
[5a45e2586f67b9cd8b2c3a3a9b8cd1b4b03467a6] Merge staging-next into staging
running '/tmp/tmp86ost7xs.sh'
Bisecting: 326 revisions left to test after this (roughly 8 steps)
[3834f731a1a0355d641b8e22148dd151bddad52d] Merge staging-next into staging
running '/tmp/tmp86ost7xs.sh'
Bisecting: 326 revisions left to test after this (roughly 8 steps)
[e99a7321592fb8111513a6e1422f04e470f46c5d] _1fps: use default SDK on Darwin (14.4)
running '/tmp/tmp86ost7xs.sh'
Bisecting: 211 revisions left to test after this (roughly 8 steps)
[33735c24b9c61ed20be578b87c7d0fc3fc834d2a] Merge branch 'haskell-updates' into staging
running '/tmp/tmp86ost7xs.sh'
Bisecting: 105 revisions left to test after this (roughly 7 steps)
[8084e5135e9d5b1068dbaa95f9309c142a26993b] ksh: set mainProgram (#453409)
running '/tmp/tmp86ost7xs.sh'
Bisecting: 52 revisions left to test after this (roughly 6 steps)
[7ed2d13bbd655fba9e33e6b82d86754acb7367ac] Revert "ffmpeg: switch to new source repo" (#453008)
running '/tmp/tmp86ost7xs.sh'
Bisecting: 27 revisions left to test after this (roughly 5 steps)
[b32b1dc15cb950995c3a2412daa079a53b89803f] release.nix: eval and build ocamlPackages
running '/tmp/tmp86ost7xs.sh'
Bisecting: 15 revisions left to test after this (roughly 4 steps)
[64c3d763875d8ecb95f152eb670f18db18e6c82b] dash: 0.5.12 -> 0.5.13.1 (#446025)
running '/tmp/tmp86ost7xs.sh'
Bisecting: 7 revisions left to test after this (roughly 3 steps)
[a72a2b0efdb537a3c766f7ec910e9d314f27bdc8] uv: 0.9.3 -> 0.9.4
running '/tmp/tmp86ost7xs.sh'
Bisecting: 4 revisions left to test after this (roughly 2 steps)
[0f767d378ecaa3f707de5b89d5ef4ca69c1a466c] Merge staging-next into staging
running '/tmp/tmp86ost7xs.sh'
Bisecting: 1 revision left to test after this (roughly 1 step)
[075b427cc548cf66d86fda4a7444e24de32226d3] uv: 0.9.3 -> 0.9.4 (#453412)
running '/tmp/tmp86ost7xs.sh'
Bisecting: 0 revisions left to test after this (roughly 1 step)
[addd85b5d06ea90d5a7923956a65baf96bcd1e9f] buildEnv: allow spaces in pathsToLink (#451871)
running '/tmp/tmp86ost7xs.sh'
Bisecting: 0 revisions left to test after this (roughly 0 steps)
[fbe214434a678004f8631a8f893d5c089e534db9] buildEnv: change pathsToLink to json decoding
running '/tmp/tmp86ost7xs.sh'
fbe214434a678004f8631a8f893d5c089e534db9 is the first bad commit
commit fbe214434a678004f8631a8f893d5c089e534db9
Author: Ivy Pierlot <ivyp@outlook.com.au>
Date:   Wed Oct 15 11:15:29 2025 +1100

    buildEnv: change pathsToLink to json decoding

 pkgs/build-support/buildenv/builder.pl  | 2 +-
 pkgs/build-support/buildenv/default.nix | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)
bisect found first bad commit

============================================================
First bad commit: fbe214434a678004f8631a8f893d5c089e534db9
Message: buildEnv: change pathsToLink to json decoding
============================================================
```
...which makes a very small change:
```
commit fbe214434a678004f8631a8f893d5c089e534db9
Author: Ivy Pierlot <ivyp@outlook.com.au>
Date:   Wed Oct 15 11:15:29 2025 +1100

    buildEnv: change pathsToLink to json decoding

diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
index f2fdf36f79e5..f66acf3d5e75 100755
--- a/pkgs/build-support/buildenv/builder.pl
+++ b/pkgs/build-support/buildenv/builder.pl
@@ -15,7 +15,7 @@ $SIG{__DIE__}  = sub { die "pkgs.buildEnv error: ", @_ };
 my $out = $ENV{"out"};
 my $extraPrefix = $ENV{"extraPrefix"};
 
-my @pathsToLink = split ' ', $ENV{"pathsToLink"};
+my @pathsToLink = @{decode_json $ENV{"pathsToLinkJSON"}};
 
 sub isInPathsToLink($path) {
     $path = "/" if $path eq "";
diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index dbeb2a629f20..5996239a16b4 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -105,6 +105,7 @@ lib.makeOverridable (
           nativeBuildInputs
           buildInputs
           ;
+        pathsToLinkJSON = builtins.toJSON pathsToLink;
         pkgs = builtins.toJSON chosenOutputs;
         extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);
         preferLocalBuild = true;
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7-zen1, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Determinate Nix 3.13.2) 2.32.4`
 - nixpkgs: `/nix/store/f640ps0hcp7w5jzg18djf8gdhl6r2rnl-source`

### Notify maintainers

Module appears unmaintained.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/464329
