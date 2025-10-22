From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.asterix_decoder: init at 0.7.9
Date: Wed, 22 Oct 2025 19:06:32 +0000
Message-ID: <454494.rc2453094560@nixpkgs.nixlore.dev>
In-Reply-To: <454494.r3367182132@nixpkgs.nixlore.dev>
References: <454494@nixpkgs.nixlore.dev> <454494.r3367182132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454494#discussion_r2453094560
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asterix_decoder/default.nix b/pkgs/development/python-modules/asterix_decoder/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  buildInputs = [ expat ];
> +
> +  meta = with lib; {
> +    description = "ASTERIX decoder in Python";
> +    license = licenses.gpl2;
> +    homepage = "https://github.com/CroatiaControlLtd/asterix";
> +    maintainers = with maintainers; [ gthm ];
> +  };

`with` before attrsets (especially `with lib;`, _especially_ file-wide ones, _**especially**_ multiple ones) has been abused to death in the past and is now frowned upon[^1]. Just prepend `lib.` where necessary

[^1]: `with` before small scopes, like lists, is fine
```suggestion
  meta = {
    description = "ASTERIX decoder in Python";
    license = lib.licenses.gpl2;
    homepage = "https://github.com/CroatiaControlLtd/asterix";
    maintainers = with lib.maintainers; [ gthm ];
  };
```
