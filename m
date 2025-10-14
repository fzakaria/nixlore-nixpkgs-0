From: "monk3yd" <monk3yd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.impit: init at 0.7.1
Date: Tue, 14 Oct 2025 07:30:18 +0000
Message-ID: <451542.rc2428181438@nixpkgs.nixlore.dev>
In-Reply-To: <451542.rc2426507482@nixpkgs.nixlore.dev>
References: <451542@nixpkgs.nixlore.dev> <451542.rc2426507482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451542#discussion_r2428181438
X-GitHub-Login: monk3yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/impit/default.nix b/pkgs/development/python-modules/impit/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rustc
> +    perl
> +  ];
> +  pythonImportsCheck = [ "impit" ];
> +  meta = with lib; {
> +    description = "HTTP client with automatic browser fingerprint generation";
> +    homepage = "https://github.com/apify/impit";
> +    license = licenses.asl20;

Is this a better approach?

```
  meta = {
    description = "HTTP client with automatic browser fingerprint generation";
    homepage = "https://github.com/apify/impit";
    changelog = "https://github.com/apify/impit/releases/tag/py-${version}";
    licenses = lib.licenses.asl20;
    maintainers = [ lib.maintainers.monk3yd ];
  };
```
