From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-vandelay: init at 1.0.2
Date: Fri, 12 Jun 2026 21:44:26 +0000
Message-ID: <530899.rc3406391991@nixpkgs.nixlore.dev>
In-Reply-To: <530899.patch.06a0e10bd7da@nixpkgs.nixlore.dev>
References: <530899@nixpkgs.nixlore.dev> <530899.patch.06a0e10bd7da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530899#discussion_r3406391991
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-vandelay/package.nix b/pkgs/by-name/st/stalwart-vandelay/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  cargoHash = "sha256-hxnnBy7YpwYhxw1jtGckNt0zU/6sdsXC8geFuwIJjWE=";
> +  __structuredAttrs = true;
> +  __darwinAllowLocalNetworking = true;
> +  doCheck = true;
> +  # called `Result::unwrap()` on an `Err` value: Tls("rustls platform verifier: unexpected error: No CA certificates were loaded from the system")
> +  nativeCheckInputs = with pkgs; [
> +    cacert
> +  ];

```suggestion
  nativeCheckInputs = [
    cacert
  ];
```

Add `cacert` to the attrset at the top of the file instead
