From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers of NixOS tests cannot ssh into another container
Date: Thu, 08 Oct 2026 16:11:34 +0000
Message-ID: <571668.c6064098686@nixpkgs.nixlore.dev>
In-Reply-To: <571668@nixpkgs.nixlore.dev>
References: <571668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571668#issuecomment-6064098686
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is happening due to our use of `requiredSystemFeatures = [ "uid-range" ];`, where file ownership outside of the nix build sandbox (true "root", user 0) maps to "nobody" inside of the build sandbox, which stresses openssh out (this check: `sb.st_uid != getuid())`). Relevant code here: https://github.com/openssh/openssh-portable/blob/V_10_6_P1/readconf.c#L2647-L2655

AFAIK, there are a couple of options here:

1. Build openssh with `SSHCONF_CHECKPERM` disabled.
2. Do something entirely too clever with a tool like bindfs to remap uid and gids ([source](https://stackoverflow.com/a/79393371)).

I feel like 1) is worth exploring.
