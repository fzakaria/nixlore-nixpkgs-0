From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] karabiner-elements: fix notarization for drivers, karabiner-dk: init at 6.2.0, kanata: Fix darwin drivers based on karabiner-elements, haskellPackages.kmonad: add output for darwinDriver
Date: Fri, 26 Sep 2025 17:49:23 +0000
Message-ID: <445407.rc2383081282@nixpkgs.nixlore.dev>
In-Reply-To: <445407.patch.4a883e81805c@nixpkgs.nixlore.dev>
References: <445407@nixpkgs.nixlore.dev> <445407.patch.4a883e81805c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445407#discussion_r2383081282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karabiner-dk/package.nix b/pkgs/by-name/ka/karabiner-dk/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  pname = "karabiner-dk";
> +  sourceVersion = "6.2.0";
> +  version = lib.defaultTo finalAttrs.sourceVersion driver-version;
> +
> +  src = fetchFromGitHub {
> +    owner = "pqrs-org";
> +    repo = "Karabiner-DriverKit-VirtualHIDDevice";
> +    tag = "v${finalAttrs.sourceVersion}";

```suggestion
    tag = "v${finalAttrs.version}";
```
