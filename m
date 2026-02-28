From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] polymath: init at 1.4.0.7
Date: Sat, 28 Feb 2026 06:04:12 +0000
Message-ID: <495100.rc2867113145@nixpkgs.nixlore.dev>
In-Reply-To: <495100.patch.61974a2ecaee@nixpkgs.nixlore.dev>
References: <495100@nixpkgs.nixlore.dev> <495100.patch.61974a2ecaee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495100#discussion_r2867113145
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymath/package.nix b/pkgs/by-name/po/polymath/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    description = "Flux Keyboard Software: Polymath";
> +    homepage = "https://fluxkeyboard.com/";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [
> +      darkjaguar91
> +    ];
> +    platforms = lib.platforms.linux;

~~Non-blocking: just to clean up what is in arch, that this package only supports x86_64-linux. I would suggest to explicitly define it like this if it's unsupported:~~
~~...~~
~~Then you don't need to include:~~
~~...~~
~~at Lines 19-25.~~

I want to make an update to this, Non-blocking: a bit of a cleanup could happen is you don't need:
```nix
let
  arch =
    if stdenv.hostPlatform.system == "x86_64-linux" then
      "amd64"
    else
      throw "Unsupported system ${stdenv.hostPlatform.system} ";
in
``` 
at Lines 19-25 because It's not used at `src` and [considered deadcode](https://en.wikipedia.org/wiki/Dead_code). If it's unsuppored on aarch64-linux and other forms of linux, then explicitly define it via meta.platforms like `platforms = [ "x86_64-linux" ];`
