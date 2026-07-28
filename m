From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolved: apply transformations to keys within resolved section
Date: Tue, 28 Jul 2026 11:47:16 +0000
Message-ID: <535649.c5103728816@nixpkgs.nixlore.dev>
In-Reply-To: <535649@nixpkgs.nixlore.dev>
References: <535649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535649#issuecomment-5103728816
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the problem you are describing, but I have no quick way out.

The options didn't appear in the config before, because the transformation looked at the wrong key. That was a regression that made it into NixOS 26.05.

In NixOS 25.11 the `DNS=` key was fully guarded around `config.networking.nameservers`, which has now become the option default.

The issue you are having is that unsetting the value renders as an empty value, which is systemd's way of unsetting a prior config value. I'm not sure what the canonical way to nuke a  key from the config would be.
