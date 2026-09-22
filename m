From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntsc-rs: init at 0.9.6
Date: Tue, 22 Sep 2026 19:43:33 +0000
Message-ID: <565615.rc4075725576@nixpkgs.nixlore.dev>
In-Reply-To: <565615.rc4074481032@nixpkgs.nixlore.dev>
References: <565615@nixpkgs.nixlore.dev> <565615.rc4074481032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565615#discussion_r4075725576
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntsc-rs/package.nix b/pkgs/by-name/nt/ntsc-rs/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +
> +  meta = {
> +    description = "Analog video and VHS effect for images and videos";
> +    homepage = "https://ntsc.rs/";
> +    changelog = "https://github.com/ntsc-rs/ntsc-rs/releases/tag/v${finalAttrs.version}";
> +    # The standalone GUI in crates/gui is GPL-3.0; the ntscrs library it builds
> +    # on is tri-licensed MIT/ISC/Apache-2.0.
> +    license = lib.licenses.gpl3Only;

Would this be more accurate?

```nix
license = with lib.licenses; AND [
  gpl3Only
  (OR [
    mit
    isc
    asl20
  ])
];
```
