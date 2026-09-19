From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Infinidream: init at 0.16.1
Date: Sat, 19 Sep 2026 17:45:17 +0000
Message-ID: <564296.rc4054069583@nixpkgs.nixlore.dev>
In-Reply-To: <564296.patch.df1f2d823206@nixpkgs.nixlore.dev>
References: <564296@nixpkgs.nixlore.dev> <564296.patch.df1f2d823206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564296#discussion_r4054069583
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/infinidream/package.nix b/pkgs/by-name/in/infinidream/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "e-dream-ai";
> +    repo = "client";
> +    tag = "v${finalAttrs.version}";
> +    fetchSubmodules = true;
> +    hash = "sha256-sMnin5FDGFQy2YxMigE1RXkuCsEQYiF9g5b8zwJJ0h0=";

```suggestion
    hash = "sha256-HfztvWByKt4L1m2pZWSRz7Md+nvQR6P/YmvfdM+MqIU=";
```
> I've added `fetchSubmodules = true;` but I could not change anything else; like remove the fetchFromGitHub for imgui nor the postPatch.

This is because you didn't change the hash of the output; Nix was still reusing the old download since you told it it should be the same. Building this locally I get a hash mismatch with the one above, and the new output has the imgui source included.
