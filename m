From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] karabiner-elements: fix notarization for drivers, karabiner-dk: init at 6.2.0, kanata: Fix darwin drivers based on karabiner-elements, haskellPackages.kmonad: add output for darwinDriver
Date: Tue, 23 Sep 2025 05:55:31 +0000
Message-ID: <445407.rc2371236860@nixpkgs.nixlore.dev>
In-Reply-To: <445407.patch.4a883e81805c@nixpkgs.nixlore.dev>
References: <445407@nixpkgs.nixlore.dev> <445407.patch.4a883e81805c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445407#discussion_r2371236860
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karabiner-dk/package.nix b/pkgs/by-name/ka/karabiner-dk/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "karabiner-dk";
> +  version = if driver-version != null then driver-version else "6.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "pqrs-org";
> +    repo = "Karabiner-DriverKit-VirtualHIDDevice";
> +    tag = "v6.2.0";
> +    sha256 = "sha256-Gw40F9gB+9sDg8swiOCfpCbc1gNHR0NbISOEJmpkWz8=";

Use `hash` instead of `sha256` and regenerate the hash.

```suggestion
    hash = "...";
```
