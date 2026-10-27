From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tine-outliner: init at 0.8.1
Date: Tue, 27 Oct 2026 20:10:27 +0000
Message-ID: <579655.rc4393593922@nixpkgs.nixlore.dev>
In-Reply-To: <579655@nixpkgs.nixlore.dev>
References: <579655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579655#discussion_r4393593922
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027201027.30fEQxFlJ3xFfjGa-IT6E0q1A5764encOwMoux_CCUE@z>

> diff --git a/pkgs/by-name/ti/tine-outliner/package.nix b/pkgs/by-name/ti/tine-outliner/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  ];
> +
> +  buildAndTestSubdir = "src-tauri";
> +
> +  tauriBuildFlags = [
> +    "--no-bundle"
> +    "--features"
> +    "custom-protocol"

You also need to disable the in-app updater. You'll need to test, but maybe something like:

```nix
tauriBuildFlags = [
  "--config"
  (builtins.toJSON {
       bundle.createUpdaterArtifacts = false;
       plugins.updater.endpoints = [ ];
     })
];
```

https://v2.tauri.app/develop/configuration-files/#extending-the-configuration
https://v2.tauri.app/plugin/updater/#building
