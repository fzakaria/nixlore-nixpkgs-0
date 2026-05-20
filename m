From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/vm: fix unpopulated `debsGrouped` after structuredAttrs refactor
Date: Wed, 20 May 2026 19:49:37 +0000
Message-ID: <522322.c4502069874@nixpkgs.nixlore.dev>
In-Reply-To: <522322@nixpkgs.nixlore.dev>
References: <522322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522322#issuecomment-4502069874
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think about adding an additional test like

```
  # Sanity check to ensure the dpkg --install commands have run
  checkPerlInstalledInDebian = runInLinuxImage (
    runCommand "check-perl" {
      diskImage = diskImages.debian13x86_64;
      diskImageFormat = "qcow2";
      memSize = 512;
    } ''
      echo Check if perl is present
      perl -v
      echo Check if perl is installed
      dpkg -l | grep 'ii *perl'
      mkdir $out
    ''
  );
```
in `test.nix`? That one fails on master but runs with this PR applied.
Maybe even paired with an assertion to check that `perl` is still in `commonDebPackages`.
