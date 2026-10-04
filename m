From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.9.1 -> 2.10.0
Date: Sun, 04 Oct 2026 21:13:54 +0000
Message-ID: <566932.c5984445084@nixpkgs.nixlore.dev>
In-Reply-To: <566932@nixpkgs.nixlore.dev>
References: <566932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566932#issuecomment-5984445084
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@staticdev I expect an author of a PR to post the relevant logs and not ask reviewers to dig through logs from an unofficial tool.

Anyway, [I took a look](https://github.com/staticdev/nixpkgs-review-gha/actions/runs/36438545724/job/108982799675#step:6:2001):

```
aurral> Running phase: patchPhase
  aurral> applying patch /nix/store/49w62zarv0vg16h4n25vksmjd7csm59q-package.json.patch
  aurral> patching file package.json
  aurral> Hunk #1 FAILED at 4.
  aurral> 1 out of 1 hunk FAILED -- saving rejects to file package.json.rej
  copying path '/nix/store/npww76vf4lwwgbk7grgr129jfvjv4739-python3.14-responses-0.26.2' from 'https://cache.nixos.org/'...
  error: Cannot build '/nix/store/cpna9wwp9r6i1vbx981h6ipz5b6qjha9-aurral-2.10.0-npm-deps.drv'.
         Reason: builder failed with exit code 1.
         Output paths:
           /nix/store/20wsbp7md3ka2wlh174lvz4i21043c4b-aurral-2.10.0-npm-deps
         Last 8 log lines:
         > Running phase: unpackPhase
         > unpacking source archive /nix/store/s2xmmx5kmn5maba4aay1gqs1x4p1gp44-source
         > source root is source
         > Running phase: patchPhase
         > applying patch /nix/store/49w62zarv0vg16h4n25vksmjd7csm59q-package.json.patch
         > patching file package.json
         > Hunk #1 FAILED at 4.
         > 1 out of 1 hunk FAILED -- saving rejects to file package.json.rej
         For full logs, run:
           nix log /nix/store/cpna9wwp9r6i1vbx981h6ipz5b6qjha9-aurral-2.10.0-npm-deps.drv
```

You should fix the patch, it doesn't apply.

---

If you don't want to apply it, it's fine, I don't think it's that important and it's not a regression. The rest of my comments will have to be dealt with anyway for the next aurral version. I will merge the PR as-is to close this back and forth. But we should be clear that this is your choice, not because node doesn't support a less specific version statement.
