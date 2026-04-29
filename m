From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Add patch addressing performance regression
Date: Wed, 29 Apr 2026 21:03:55 +0000
Message-ID: <514498.c4347500352@nixpkgs.nixlore.dev>
In-Reply-To: <514498@nixpkgs.nixlore.dev>
References: <514498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514498#issuecomment-4347500352
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the input, @thiagokokada. I'd like to better understand where the slowness you report comes from. Mind doing some measurements and reporting them here in the same tabular manner as in the PRs description. To better compare results it might be necessary we add information about the hardware the tests are run on. What do you say?

It is not really easy to measure this because whatever method `man + groff 1.23` is using only shows when you do it in an interactive method, not when rendering via `cat` and redirecting the output to `/dev/null`. But it is really noticeable if you just run something like:

```
$ man /run/current-system/sw/share/man/man5/configuration.nix.5.gz
```

If you want to test yourself, see here a copy of my rendered `configuration.nix.5.gz` file: [configuration.nix.5.gz](https://github.com/user-attachments/files/27217909/configuration.nix.5.gz).
