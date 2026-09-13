From: "karaolidis" <karaolidis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cleanuparr: init at 2.10.12
Date: Sun, 13 Sep 2026 11:20:25 +0000
Message-ID: <561246.rc3999467028@nixpkgs.nixlore.dev>
In-Reply-To: <561246.patch.49f19d413765@nixpkgs.nixlore.dev>
References: <561246@nixpkgs.nixlore.dev> <561246.patch.49f19d413765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561246#discussion_r3999467028
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cleanuparr/package.nix b/pkgs/by-name/cl/cleanuparr/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    hash = "sha256-HVA869ahw3PS9/a9JLhHS8KieioHAdRYjp2U47WcmVU=";
> +  };
> +
> +  preBuild = ''
> +    cd code/frontend
> +    npm ci
> +    patchShebangs node_modules
> +    npm run build

```diff
   preBuild = ''
     cd code/frontend
-    npm ci
-    patchShebangs node_modules
     npm run build
```

`npmConfigHook` already runs these.
