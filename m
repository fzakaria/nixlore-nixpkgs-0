From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hugo: 0.155.3 -> 0.158.0
Date: Sat, 21 Mar 2026 16:31:09 +0000
Message-ID: <501960.c4103675546@nixpkgs.nixlore.dev>
In-Reply-To: <501960@nixpkgs.nixlore.dev>
References: <501960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501960#issuecomment-4103675546
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this. In the future, I appreciate any direct feedback, and would be happy to consider and make requested changes. Is there any specific reason you closed my PR and re-opened this instead of that?

When I was making my changes, I did find it odd that this was failing, and made your suggested fix. I received the following error when I added git as a native check input.

```
error: Cannot build '/nix/store/xw5fic04csln3n9fa2f5bxcy1db0qsrm-hugo-0.158.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/07pm1dwim5d1b0r644k2i4la2iqp82sq-hugo-0.158.0
       Last 25 log lines:
       >         testscript.go:584: > dostounix golden/vendor.txt
       >             > hugo mod vendor
       >             [stderr]
       >             hugo: collected modules in 1529 msfailed to load modules: failed to download module github.com/bep/hugo-mod-misc/dummy-content@v0.2.0: failed to execute 'go [mod download -json github.com/bep/hugo-mod-misc/dummy-content@v0.2.0]': failed to execute binary "go" with args [mod download -json github.com/bep/hugo-mod-misc/dummy-content@v0.2.0]:  *errors.errorString: github.com/bep/hugo-mod-misc/dummy-content@v0.2.0: invalid version: git ls-remote -q --end-of-options https://github.com/bep/hugo-mod-misc in $WORK/hugocache/modules/filecache/modules/pkg/mod/cache/vcs/6226c025f47fd99edce4dbaea75ee936108fc6ac4ef8679e468a34d731f499e4: exit status 128:
       >               fatal: unable to access 'https://github.com/bep/hugo-mod-misc/': Could not resolve host: github.com
       >             [exit status 1]
       >             FAIL: testscripts/commands/mod_vendor__versions.txt:3: unexpected command failure
       >
       >     --- FAIL: TestCommands/hugo__static_issue14507 (1.52s)
       >         testscript.go:584: > hugo
       >             [stdout]
       >             Total in 1481 ms
       >             [stderr]
       >             go: no module dependencies to download
       >             go: github.com/gohugoio/hugoTestModule2@upgrade: module github.com/gohugoio/hugoTestModule2: git ls-remote -q --end-of-options https://github.com/gohugoio/hugoTestModule2 in $WORK/hugocache/modules/filecache/modules/pkg/mod/cache/vcs/d2f91cdfc76314648077ca39b736383f6f0c08314f7cec8ae977d44a738e2220: exit status 128:
       >                   fatal: unable to access 'https://github.com/gohugoio/hugoTestModule2/': Could not resolve host: github.com
       >             hugo: collected modules in 1480 msfailed to load modules: failed to get ["github.com/gohugoio/hugoTestModule2@upgrade"]: failed to execute 'go [get github.com/gohugoio/hugoTestModule2@upgrade]': failed to execute binary "go" with args [get github.com/gohugoio/hugoTestModule2@upgrade]: go: github.com/gohugoio/hugoTestModule2@upgrade: module github.com/gohugoio/hugoTestModule2: git ls-remote -q --end-of-options https://github.com/gohugoio/hugoTestModule2 in $WORK/hugocache/modules/filecache/modules/pkg/mod/cache/vcs/d2f91cdfc76314648077ca39b736383f6f0c08314f7cec8ae977d44a738e2220: exit status 128:
       >               fatal: unable to access 'https://github.com/gohugoio/hugoTestModule2/': Could not resolve host: github.com
       >              *errors.errorString
       >             [exit status 1]
       >             FAIL: testscripts/commands/hugo__static_issue14507.txt:1: unexpected command failure
       >
       > FAIL
       > FAIL      github.com/gohugoio/hugo        1.770s
       > FAIL
       For full logs, run:
         nix log /nix/store/xw5fic04csln3n9fa2f5bxcy1db0qsrm-hugo-0.158.0.drv
```

`github.com` resolves fine on my host. Do I need to set anything up to support this kind of test? I'm new to nixpkgs contribution, so this led me to believe that checks were intentionally run in a network sandbox, and I figured any tests that relied on the internet may not be supported. I know this is the case with `nixosTests`. Any chance I have something misconfigured? Or the sandboxing is setup differently between `aarch64-darwin` and `x86_64-linux`?
