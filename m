From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] inetutils: 2.6 -> 2.7, apply patches for CVE-2026-24061
Date: Sun, 08 Feb 2026 15:02:11 +0000
Message-ID: <483583.c3867359105@nixpkgs.nixlore.dev>
In-Reply-To: <483583@nixpkgs.nixlore.dev>
References: <483583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483583#issuecomment-3867359105
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks the build of inetutils on darwin:
```
openat-die.c:38:10: error: format string is not a string literal (potentially insecure) [-Werror,-Wformat-security]
   37 |   error (exit_failure, errnum,
      |   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   38 |          _("unable to record current working directory"));
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
