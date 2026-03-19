From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Thu, 19 Mar 2026 18:42:40 +0000
Message-ID: <500271.c4092477869@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4092477869
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: You explicitly force rsa4096 as keyType, so this theory is very likely. The ACME module has defaulted to ec384 and then ec256 for years now.

Oh, wow. Thank you, I completely forgot about that. I set that 4 years ago for compatibility with SerenityOS, apparently. Removed that, works now. 🫠

Re PAM: In principle I agree, but LDAP is a whole beast with the popular implementations being arcane (OpenLDAP), or proprietary (AD) -- maybe something like lldap is a light in the dark here, I haven't tried it --, and the alternatives probably amount to keeping a mail-specific user database (which I've done by necessity with Samba before and doing now with NFS and it is annoying). I think PAM is a good middle-ground for small deployments.

In principle I do agree with you though and in the long term I do want to move away from PAM for this for my own setup. Perhaps it might be a good idea to turn enablePAM off by default, to lightly discourage using it. I wouldn't remove the option altogether though.
