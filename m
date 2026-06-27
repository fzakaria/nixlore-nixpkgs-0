From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fixes systemd-boot assertion issue introduced by #535309
Date: Sat, 27 Jun 2026 10:44:44 +0000
Message-ID: <535825.c4816863020@nixpkgs.nixlore.dev>
In-Reply-To: <535825@nixpkgs.nixlore.dev>
References: <535825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535825#issuecomment-4816863020
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If @K900 agrees, I'll create a new PR with the following changes:
- make `systemd-boot.nix` assertion even stricter by always expecting an explicit `efiBootStub = true`. This would only manifest when users create a fully custom (not using `linuxManualConfig`) kernel package, for example from a prebuilt kernel.
- autodetect features in `linuxManualConfig` as @ninelore suggested
- keep the changes from my previous PR: `features ? {}` and trivial `inherit` in the `passthru`
