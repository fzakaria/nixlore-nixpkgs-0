From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipa: install shells into well-known paths
Date: Sun, 26 Oct 2025 22:46:46 +0000
Message-ID: <448947.c3448983064@nixpkgs.nixlore.dev>
In-Reply-To: <448947@nixpkgs.nixlore.dev>
References: <448947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448947#issuecomment-3448983064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do wonder if this behavior belongs within the ipa module itself since it changes something that's pretty fundamental to nixos.

The login shells in passwd use ``/run/current-system/sw/bin/bash``. To use these we would need to patch sssd or pam and I think at this point this would be worse and a lot hackier. /bin/sh is create in the activation script. Not sure if we should move it that deep.
So I would not know a better place for this.
