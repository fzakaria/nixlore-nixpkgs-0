From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Thu, 25 Jun 2026 21:48:45 +0000
Message-ID: <453557.c4804447260@nixpkgs.nixlore.dev>
In-Reply-To: <453557@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#issuecomment-4804447260
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to run account-utils against various display managers, and found we need to consistently use `pam_unix_ng`, otherwise the account-utils module disabling suid `unix_chkpwd` will break things. I also noticed we can enable checks on account-utils.

Proposed https://github.com/NixOS/nixpkgs/pull/535402 to do these things, making account-utils work with all the display managers we have.
