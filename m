From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wa-crypt-tools: init at 0.1.0
Date: Wed, 10 Sep 2025 06:52:31 +0000
Message-ID: <441555.rc2335737938@nixpkgs.nixlore.dev>
In-Reply-To: <441555.patch.62f279f6caea@nixpkgs.nixlore.dev>
References: <441555@nixpkgs.nixlore.dev> <441555.patch.62f279f6caea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441555#discussion_r2335737938
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wa-crypt-tools/package.nix b/pkgs/by-name/wa/wa-crypt-tools/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "protobuf >= 5.27.3,< 5.28.0" "protobuf"
> +  '';
> +
> +  postInstallCheck = ''
> +    $out/bin/wadecrypt -h
> +  '';

```suggestion
  nativeCheckInputs = [versionCheckHook];
```
