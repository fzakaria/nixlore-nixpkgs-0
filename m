From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.otr: init at 2.1.0
Date: Sun, 03 Aug 2025 16:16:35 +0000
Message-ID: <428899.rc2250036592@nixpkgs.nixlore.dev>
In-Reply-To: <428899.patch.e8f1900e2a62@nixpkgs.nixlore.dev>
References: <428899@nixpkgs.nixlore.dev> <428899.patch.e8f1900e2a62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428899#discussion_r2250036592
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/otr/default.nix b/pkgs/development/python-modules/otr/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  dependencies = [
> +    cryptography
> +    gmpy2
> +    python3-application
> +  ];
> +
> +  # no tests exist
> +  doCheck = false;

```suggestion
  checkPhase = ''
    runHook preCheck
    
    python3 test.py
    
    runHook postCheck
  '';
```
