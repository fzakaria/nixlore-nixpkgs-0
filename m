From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Fri, 14 Aug 2026 03:11:16 +0000
Message-ID: <552103.rc3780730414@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.36a6c18639cf@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.36a6c18639cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r3780730414
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/provision-check-sort.lua b/nixos/modules/services/mail/stalwart/provision-check-sort.lua
> @@ -0,0 +1,349 @@
> [...]
> +	for line in input:gmatch("([^\n]+)") do
> +		ln = ln + 1
> +		local op = json.decode(line, 1, json.null)
> +
> +		if jty(op) ~= "object" then return err("<line " .. ln .. ">", "expected line to be an object (got `%s`)", jty(op)) end
> +		if jty(op["@type"]) ~= "string" then return err("<line " .. ln .. ">", "expected `@type` field to be a string (got `%s`)", jty(op)) end
> +		if jty(op.object) ~= "string" then return err("<line " .. ln .. ">", "expected `object` field to be a string (got `%s`)", jty(op)) end
> +		if jty(op.value) ~= "object" then err("<operation: " .. op["@type"] .. " " .. op.object .. ">", "expected `value` field to be an object (got `%s`)", jty(op.value)) end

This feels like this should return the err, but I'm not sure
