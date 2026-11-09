From: "kiriwalawren" <kiriwalawren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainerr: init at 3.31.0
Date: Mon, 09 Nov 2026 20:13:33 +0000
Message-ID: <577983.rc4517464014@nixpkgs.nixlore.dev>
In-Reply-To: <577983.rc4517304769@nixpkgs.nixlore.dev>
References: <577983@nixpkgs.nixlore.dev> <577983.rc4517304769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577983#discussion_r4517464014
X-GitHub-Login: kiriwalawren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maintainerr/package.nix b/pkgs/by-name/ma/maintainerr/package.nix
> @@ -0,0 +1,221 @@
> [...]
> +    fi
> +    cp -r apps/ui/dist $out/lib/maintainerr/apps/server/dist/ui
> +    cp -r apps/server/assets $out/lib/maintainerr/apps/server/dist/assets
> +
> +    cp -r packages/contracts/dist packages/contracts/package.json $out/lib/maintainerr/packages/contracts/
> +    if [ -d packages/contracts/node_modules ]; then
> +      cp -r packages/contracts/node_modules $out/lib/maintainerr/packages/contracts/
> +    fi

Could you explain what you mean by "native nix conditions", or point me at some documentation that so that I can figure it out myself? This is the first time I have heard this term. I imagine it means that you want me to do:
```nix
${if exists then "cp -r..." else ""}
```
But I am not sure how to check for the existence of a folder in the staging area like this.

Or do you mean that these if statements silently adapt if upstream's layout changes, so a future version bump could
 drop or gain those directories without anyone noticing. And what you really want is for those conditionals to not be there at all?
