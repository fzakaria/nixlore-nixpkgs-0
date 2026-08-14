From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Fri, 14 Aug 2026 05:09:14 +0000
Message-ID: <552103.rc3781262726@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc3780674428@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc3780674428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r3781262726
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/provision-check-sort.lua b/nixos/modules/services/mail/stalwart/provision-check-sort.lua
> @@ -0,0 +1,349 @@
> [...]
> +		})
> +	end
> +
> +	-- report any ids that went undefined
> +	for id, waiters in pairs(awaiting_definition) do
> +		for _, waiter in ipairs(waiters) do
> +			err(waiter.parent, "undefined id: %s", id)
> +			issues = issues + 1

yep, remnant of a refactor, tyty
