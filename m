From: "yazeed" <yazeed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proc-cli: init at 2.4.0
Date: Sun, 01 Nov 2026 11:44:15 +0000
Message-ID: <581248.c6557478246@nixpkgs.nixlore.dev>
In-Reply-To: <581248@nixpkgs.nixlore.dev>
References: <581248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581248#issuecomment-6557478246
X-GitHub-Login: yazeed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the review. the aarch64-darwin failure was the macOS sandbox: three tests listen on 127.0.0.1 and one reads /etc/passwd. pushed `__darwinAllowLocalNetworking` and a skip for that one test; it now builds and passes with `sandbox = relaxed`.

on `platforms.unix`: it also covers openbsd, illumos, cygwin and redox, where proc has no port reader. 2.2.0 adds freebsd and netbsd, so I'll widen it to those then.
