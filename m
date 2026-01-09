From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gearmulator: init at 2.1.1
Date: Fri, 09 Jan 2026 09:16:26 +0000
Message-ID: <478311.rc2675425578@nixpkgs.nixlore.dev>
In-Reply-To: <478311.patch.fc68b03d7fd0@nixpkgs.nixlore.dev>
References: <478311@nixpkgs.nixlore.dev> <478311.patch.fc68b03d7fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478311#discussion_r2675425578
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gearmulator/package.nix b/pkgs/by-name/ge/gearmulator/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    ${lib.optionalString enableVST2 ''
> +      ln -s ${vst2-sdk}/pluginterfaces source/vstsdk2.4.2/
> +      ln -s ${vst2-sdk}/public.sdk source/vstsdk2.4.2/
> +    ''}
> +  '';

```suggestion
  postPatch = lib.optionalString enableVST2 ''
    ln -s ${vst2-sdk}/pluginterfaces source/vstsdk2.4.2/
    ln -s ${vst2-sdk}/public.sdk source/vstsdk2.4.2/
  '';
```
