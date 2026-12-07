From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] biliup{,-unwrapped}: init at 1.3.4, drop biliup-rs and create alias
Date: Mon, 07 Dec 2026 11:37:40 +0000
Message-ID: <580073.rc4824729902@nixpkgs.nixlore.dev>
In-Reply-To: <580073.patch.306dac1a8315@nixpkgs.nixlore.dev>
References: <580073@nixpkgs.nixlore.dev> <580073.patch.306dac1a8315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580073#discussion_r4824729902
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207113740.soNx4lxbbSxeUTaXRf_6USK_wHEY-EqaXnQAwRsJ9F0@z>

> diff --git a/pkgs/by-name/bi/biliup/package.nix b/pkgs/by-name/bi/biliup/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    strictDeps = true;
> +
> +    nativeBuildInputs = [ makeWrapper ];
> +
> +    passthru.unwrapped = biliup-unwrapped;
> +
> +    meta = (biliup-unwrapped.meta or { }) // {
> +      mainProgram = "biliup";

Add `description = biliup-unwrapped.meta.description;` to make `meta.position` point to this file.
