From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nut: fix systemd units to more closely match upstream units
Date: Wed, 10 Jun 2026 04:50:29 +0000
Message-ID: <530197.rc3385577027@nixpkgs.nixlore.dev>
In-Reply-To: <530197.rc3385509007@nixpkgs.nixlore.dev>
References: <530197@nixpkgs.nixlore.dev> <530197.rc3385509007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530197#discussion_r3385577027
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nut/hardcode-systemd-analyze.patch b/pkgs/by-name/nu/nut/hardcode-systemd-analyze.patch

Yeah, I elaborated in the commit message, but it's because systemd-analyze doesn't work in the sandbox. It tries to create /run/systemd and can't do it, so it fails and there's no way to override it out-of-the-box.
