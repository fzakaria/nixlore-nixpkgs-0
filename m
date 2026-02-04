From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sssd: remove unnecessary capabilities
Date: Wed, 04 Feb 2026 16:44:39 +0000
Message-ID: <479292.r3752108582@nixpkgs.nixlore.dev>
In-Reply-To: <479292@nixpkgs.nixlore.dev>
References: <479292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479292#pullrequestreview-3752108582
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for noticing, we definitely gave sssd too much capability!

However after a bit of spelunking into sssd's source code, I found that the latest version of `sssd` still needs 3 capabilities:

- `CAP_SETGID`
- `CAP_SETUID`
- `CAP_DAC_READ_SEARCH`

This is "documented" here: https://github.com/SSSD/sssd/blob/2.11.1/Makefile.am#L106-L115

Could you update your PR to only include those three?
