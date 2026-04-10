From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: add passthru & improve installPhase
Date: Fri, 10 Apr 2026 14:57:58 +0000
Message-ID: <508532.rc3065054553@nixpkgs.nixlore.dev>
In-Reply-To: <508532.rc3064877033@nixpkgs.nixlore.dev>
References: <508532@nixpkgs.nixlore.dev> <508532.rc3064877033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508532#discussion_r3065054553
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
> @@ -117,37 +125,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      ''
> -        runHook preInstall
> +    ''
> +      runHook preInstall
>  
> -      ''
> -      + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      ${lib.optionalString stdenv.hostPlatform.isDarwin ''

Given that it's cosmetic, it comes down to unification across `nixpkgs` or personal preferences. Either is correct; I just noticed the use of `${lib.optionalString ...}` inside phase strings rather than concatenation. E.g., `librecad`, `mqtt-explorer`, `remmina` (among, I think, ~6.9k packages).

If there is a document that guides one preference over the other, I have to state that I was not aware of it? 🤔 

---

To reiterate, the concatenation form is functionally equivalent. And I'd let you weigh in if it's not, and if I didn't align with something?
