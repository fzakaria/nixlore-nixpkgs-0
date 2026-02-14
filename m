From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] signal-desktop: fix darwin build
Date: Sat, 14 Feb 2026 14:45:05 +0000
Message-ID: <438033.c3902016750@nixpkgs.nixlore.dev>
In-Reply-To: <438033@nixpkgs.nixlore.dev>
References: <438033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438033#issuecomment-3902016750
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iamanaws  Looking at the build, from your work, I see lots of warnings like this:
```
Warning: supplying the --target arm64-apple-macos != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
```
Do you happen to know wether we should fix this?

Same for
```
In file included from <built-in>:544:
<command line>:5:9: warning: '_LIBCPP_HARDENING_MODE' macro redefined [-Wmacro-redefined]
    5 | #define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_NONE
      |         ^
<command line>:1:9: note: previous definition is here
    1 | #define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_EXTENSIVE
      |         ^
1 warning generated.
```
This is all after a rebase. Now the build works and is testable too. This looks good!

@iamanaws how do you want to proceed from here? I could pull in your contributions to this pull request, or I could close it and you reopen a new one. What do you prefer?
