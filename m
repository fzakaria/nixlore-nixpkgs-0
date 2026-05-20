From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: support empty-string values via `lib.kernel.freeform ""`
Date: Wed, 20 May 2026 06:39:19 +0000
Message-ID: <517382.rc3271719583@nixpkgs.nixlore.dev>
In-Reply-To: <517382.patch.b7cd9bb86444@nixpkgs.nixlore.dev>
References: <517382@nixpkgs.nixlore.dev> <517382.patch.b7cd9bb86444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517382#discussion_r3271719583
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generate-config.pl b/pkgs/os-specific/linux/kernel/generate-config.pl

I'd do this instead:
```suggestion
{
    local @ARGV = ("$buildRoot/.config", "$buildRoot/include/config/auto.conf");
    # Edits files in-place
    local $^I   = "";
    while (<>) {
        s/\Q$emptyStringSentinel\E//g;
        print;
    }
}
```
Also, maybe I'd not declare a global `emptyStringSentinel` variable and use its value inline here and below.
