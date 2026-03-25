From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "[Backport release-25.11] opensmtpd-filter-dkimsign: fix libexec path inconsistency"
Date: Wed, 25 Mar 2026 03:55:54 +0000
Message-ID: <503163.c4122974233@nixpkgs.nixlore.dev>
In-Reply-To: <503163@nixpkgs.nixlore.dev>
References: <503163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503163#issuecomment-4122974233
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, he probably hardcoded a path to the filter. My fix is indeed not enough, but I think it's still needed because `services.opensmtpd.procPackages` still links from `libexec/smtpd` instead of `libexec/opensmtpd`. Now that I found where the real issue is the proc_path.diff does not cover another usage of `PATH_LIBEXEC`, I will open another PR for it.

Please revert this for him. I can use the filter from unstable after all.
