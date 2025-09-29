From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oscgoesbrrr: init at 1.42.0
Date: Mon, 29 Sep 2025 03:43:04 +0000
Message-ID: <447061.rc2386611264@nixpkgs.nixlore.dev>
In-Reply-To: <447061.patch.c0dc8b495e5d@nixpkgs.nixlore.dev>
References: <447061@nixpkgs.nixlore.dev> <447061.patch.c0dc8b495e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447061#discussion_r2386611264
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oscgoesbrrr/package.nix b/pkgs/by-name/os/oscgoesbrrr/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    description = "Make haptics in real life go BRRR from VRChat";
> +    homepage = "https://github.com/OscToys/OscGoesBrrr";
> +    license = licenses.cc-by-nc-sa-40;
> +    maintainers = with lib.maintainers; [
> +      TheButlah
> +    ];
> +    inherit mainProgram;
> +  };

Lets avoid using `with lib;` around the `meta` block. While it has been used a lot in the past, it is discouraged today, because it increase eval time at large scale, and as known caveats.

```suggestion
  meta = {
    description = "Make haptics in real life go BRRR from VRChat";
    homepage = "https://github.com/OscToys/OscGoesBrrr";
    license = lib.licenses.cc-by-nc-sa-40;
    maintainers = with lib.maintainers; [ TheButlah ];
    mainProgram = "oscgoesbrrr";
  };
```
