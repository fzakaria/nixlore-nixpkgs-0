From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security/tpm2: tssGroup must be a system group
Date: Fri, 13 Feb 2026 20:26:16 +0000
Message-ID: <489756.c3899288700@nixpkgs.nixlore.dev>
In-Reply-To: <489756@nixpkgs.nixlore.dev>
References: <489756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489756#issuecomment-3899288700
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reproduced this.

Two workarounds in case it helps:
1. Manually create a tss system user and group:
```
users.users.tss = {
  isSystemUser = true;
  group = "tss";
};
```

2. Enable the user-space resource manager. (This is the configuration recommended by the authors of the tpm2-tss software, unless you have a specific reason to want a kernel-space resource manager.)
```
security.tpm2.abrmd.enable = true;
```

Pondering what the right way to fix this is, as the "right" fix IMO would involve adding a isSystemGroup option to the users.groups option, which would be a lot of work in a critical area of the system.
