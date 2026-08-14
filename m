From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Fri, 14 Aug 2026 05:07:59 +0000
Message-ID: <552103.rc3781258177@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc3780654439@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc3780654439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r3781258177
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/provision-check-sort.lua b/nixos/modules/services/mail/stalwart/provision-check-sort.lua
> @@ -0,0 +1,349 @@
> [...]
> +				if awaiting_definition[val] then table.insert(awaiting_definition[val], new)
> +				else awaiting_definition[val] = { new } end
> +			end
> +		elseif beh.kind == "list" then
> +			if jty(val) ~= "object" then return err(parent, "expected `%s` to be an object mapping stringified integers to `%s` (got `%s`)", nameof(beh), beh.of, jty(val)) end
> +			for k, elem in pairs(val) do
> +				local success, nk = pcall(tonumber, k)
> +				if not success then err(parent, "`%s` key `%s` cannot convert to an integer", nameof(beh), k)

couldve sworn it threw an error >.<
