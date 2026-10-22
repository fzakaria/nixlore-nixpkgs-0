From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Thu, 22 Oct 2026 11:55:33 +0000
Message-ID: <577286.r5613735168@nixpkgs.nixlore.dev>
In-Reply-To: <577286@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#pullrequestreview-5613735168
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A few general concerns:
- upgrading in place from sable v1 to sable-next with migration of user sessions does seem to be supported: [v1-v2-migration.md](https://git.sable.moe/SableClient/sable-next/src/branch/main/docs/v1-v2-migration.md)
- however:
  > Encrypted historical stores require their original passphrase; unsupported stores fail without publishing an account. Close v1 windows before upgrading so both versions cannot rotate the same refresh token. Retained data alone does not make rollback work with rotated tokens.

  This definitely requires some form of heads-up to the user. Maybe in the form of an eval warning, maybe even a separate package that needs to be intentionally switched to on existing installs. What's good is that sable wasn't on a stable channel yet, that's one concern less.
  - sable v1 is "no longer actively maintained", but IMO it can be kept around under the old package attribute *for now*.
- Have you tested if the config.json mechanism we re-use from cinny still works the same? I couldn't find a mention of this at first glance.
