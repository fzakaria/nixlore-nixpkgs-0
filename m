From: "haras-unicorn" <haras-unicorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security-ca: make ca bundle overrideable via internal option
Date: Fri, 03 Apr 2026 10:33:34 +0000
Message-ID: <501605.c4182928432@nixpkgs.nixlore.dev>
In-Reply-To: <501605@nixpkgs.nixlore.dev>
References: <501605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501605#issuecomment-4182928432
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, your code doesn't make it clear at all what you are actually trying to achieve.
> 
> If you want to create the bundle at runtime, be it during activation, in a systemd-unit or by any other means, couldn't you just write the bundle at runtime? `/etc` is writable, so why would you need an option for that?
> 
> Adding an option to allow effectively disabling this module without needing to shim its options (as you would need to with disabledModules) is something debatable, but this PR is just not a very good API IMO.

sorry for not being clear

yes i can write it at runtime

but that doesnt replace the bundle that is being used by other nixpkgs modules

because other nixpkgs modules use the `security.pki.caBundle`: [link for example](https://github.com/NixOS/nixpkgs/blob/5daa6fcb28dd9e4a394bf609eccf138857cc0f8c/nixos/modules/programs/lix.nix#L22)

i was reading the history of this module as well - the `security.pki.caBundle` option was added so that modules like the example i gave would stop using a hardcoded value like `/etc/ssl/certs/ca-bundle.crt`

but it was added as read-only - which is fine in 99% of usecases but not for mine
