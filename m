From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-cli: init at 0.1.1
Date: Tue, 24 Mar 2026 03:10:53 +0000
Message-ID: <490230.rc2978727848@nixpkgs.nixlore.dev>
In-Reply-To: <490230.patch.391fc2d71a73@nixpkgs.nixlore.dev>
References: <490230@nixpkgs.nixlore.dev> <490230.patch.391fc2d71a73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490230#discussion_r2978727848
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playwright-cli/package.nix b/pkgs/by-name/pl/playwright-cli/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/playwright-cli \
> +      --set-default PLAYWRIGHT_BROWSERS_PATH ${playwright-driver.browsers}
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
Avoid with lib; and use explicit attribute access (e.g., lib.licenses.asl20, with lib.maintainers;). with breaks static analysis and makes name origins ambiguous.

https://nix.dev/anti-patterns/language#with-attrset-expression
