From: "kawayww" <kawayww@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tola: 0.8.0 -> 0.8.1
Date: Wed, 21 Oct 2026 14:57:49 +0000
Message-ID: <576712.c6319131273@nixpkgs.nixlore.dev>
In-Reply-To: <576712@nixpkgs.nixlore.dev>
References: <576712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576712#issuecomment-6319131273
X-GitHub-Login: kawayww
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Darwin failure seems to be sandbox related, so it needs `__darwinAllowLocalNetworking = true;` and probably needs to skip tests that failed with `unable to start FSEvent stream` on darwin.

Instead of skipping those tests, would a narrow `sandboxProfile` allow be acceptable?

```nix
__darwinAllowLocalNetworking = true;
sandboxProfile = ''
  (allow mach-lookup (global-name "com.apple.FSEvents"))
''
```
