From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.34 -> 1.5.35
Date: Tue, 08 Dec 2026 21:50:45 +0000
Message-ID: <589998.rc4848250612@nixpkgs.nixlore.dev>
In-Reply-To: <589998.patch.b2b145c482a9@nixpkgs.nixlore.dev>
References: <589998@nixpkgs.nixlore.dev> <589998.patch.b2b145c482a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589998#discussion_r4848250612
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ib/ibus/package.nix b/pkgs/by-name/ib/ibus/package.nix
> @@ -111,71 +88,71 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    (lib.enableFeature (!libOnly) "gtk4")
> -    (lib.enableFeature (!libOnly) "xim")
> -    (lib.enableFeature (!libOnly) "appindicator")
> -    (lib.enableFeature (!libOnly) "tests")
> -    (lib.enableFeature (!libOnly) "install-tests")
> -    (lib.enableFeature (!libOnly) "emoji-dict")
> -    (lib.enableFeature (!libOnly) "unicode-dict")
> +  mesonFlags = [

```suggestion
  mesonFlags = [
    (lib.mesonOption "localstatedir" "/var")
```

https://github.com/search?q=lang%3Anix+repo%3Anixos%2Fnixpkgs+%28lib.mesonOption+%22localstatedir%22+%22%2Fvar%22%29&type=code

or else it will end up in a nix store path
