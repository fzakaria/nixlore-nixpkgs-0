From: "Lykos153" <Lykos153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sun, 15 Nov 2026 00:01:18 +0000
Message-ID: <552103.rc4576303059@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.36a6c18639cf@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.36a6c18639cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4576303059
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/provision-check-sort.lua b/nixos/modules/services/mail/stalwart/provision-check-sort.lua
> @@ -0,0 +1,400 @@
> [...]
> +						-- quick and dirty way to trigger the condition
> +						if type(field) ~= "string" then match_fields = nil end
> +					end
> +				end
> +				if op.matchOn ~= nil and op.matchOn ~= json.null and op.matchOn ~= "*" and not match_fields then err("<operation: " .. op["@type"] .. " " .. op.object .. ">", "expected `matchOn` field to be null, \"*\", or an array of strings (got `%s`)", jty(op.matchOn)) end
> +
> +				-- ignore empty object sets, so stalwart-cli doesn't complain about them
> +				if not next(op.value) then goto continue end

Empty values must be allowed for reconcile, otherwise it's impossible to delete all objects of a kind.

```suggestion
				if op["@type"] == "upsert" and not next(op.value) then goto continue end
```
