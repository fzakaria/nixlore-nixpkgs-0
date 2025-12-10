From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stable-diffusion-cpp: init at master-406-d939f6e
Date: Wed, 10 Dec 2025 15:15:34 +0000
Message-ID: <469575.rc2607077344@nixpkgs.nixlore.dev>
In-Reply-To: <469575.patch.ecc44a126338@nixpkgs.nixlore.dev>
References: <469575@nixpkgs.nixlore.dev> <469575.patch.ecc44a126338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469575#discussion_r2607077344
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stable-diffusion-cpp/package.nix b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
> @@ -0,0 +1,181 @@
> [...]
> +      echo "installing convert.py and creating sd-convert-to-ggml wrapper"
> +      mkdir -p $out/libexec
> +      install -Dm644 "$src/models/convert.py" "$out/libexec/convert.py"
> +      if [ -f "$src/models/vocab.json" ]; then
> +        install -Dm644 "$src/models/vocab.json" "$out/libexec/vocab.json"
> +      fi
> +
> +      ${makeWrapper}/bin/makeWrapper "${pythonEnv}/bin/python" "$out/bin/sd-convert-to-ggml" \

```suggestion
      makeWrapper "${pythonEnv}/bin/python" "$out/bin/sd-convert-to-ggml" \
```
add makeWrapper to nativeBuildInputs instead
