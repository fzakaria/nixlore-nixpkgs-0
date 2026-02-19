From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ansible-language-server: init at 1.2.4
Date: Thu, 19 Feb 2026 17:20:53 +0000
Message-ID: <491443.rc2829122099@nixpkgs.nixlore.dev>
In-Reply-To: <491443.patch.42d38666ca8e@nixpkgs.nixlore.dev>
References: <491443@nixpkgs.nixlore.dev> <491443.patch.42d38666ca8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491443#discussion_r2829122099
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/ansible-language-server/default.nix b/pkgs/development/tools/language-servers/ansible-language-server/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    mkdir -p $out/lib/node_modules/ansible-language-server/bin
> +    cp packages/ansible-language-server/bin/ansible-language-server $out/lib/node_modules/ansible-language-server/bin/
> +
> +    mkdir -p $out/bin
> +    makeWrapper ${pkgs.nodejs}/bin/node $out/bin/ansible-language-server \
> +      --prefix PATH : ${pkgs.python3}/bin \
> +      --add-flags "$out/lib/node_modules/ansible-language-server/out/server/src/server.js"
> +  '';

```suggestion
	runHook postInstall
  '';
```
