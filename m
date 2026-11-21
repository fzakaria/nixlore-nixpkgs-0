From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral_213: init at 2.13.0
Date: Sat, 21 Nov 2026 20:16:16 +0000
Message-ID: <591428.r6007901658@nixpkgs.nixlore.dev>
In-Reply-To: <591428@nixpkgs.nixlore.dev>
References: <591428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591428#pullrequestreview-6007901658
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@booxter The new 2.13 package inherits release-26.05’s [Restart=on-failure](https://github.com/NixOS/nixpkgs/blob/0eb6dfb2f7d4f33df6d0f8501eeffd96b6da8d12/nixos/modules/services/misc/aurral.nix#L103).

I reproduced the actual application flow:

- Restore returns HTTP 202 and shuts down successfully.
- The service becomes inactive; the health endpoint stops responding.
- A manual start applies the backup and restores the backed-up state.

We need `Restart=always` fix, or a migration-specific service override, with an actual backup/restore regression test.
