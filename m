From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: 3.2.32 -> 3.2.34
Date: Sun, 27 Sep 2026 13:57:02 +0000
Message-ID: <564893.rc4115604157@nixpkgs.nixlore.dev>
In-Reply-To: <564893.patch.be14653947b6@nixpkgs.nixlore.dev>
References: <564893@nixpkgs.nixlore.dev> <564893.patch.be14653947b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564893#discussion_r4115604157
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qq/package.nix b/pkgs/by-name/qq/qq/package.nix
> @@ -31,12 +33,43 @@
> [...]
> +          curl -fsS -X POST "https://im.qq.com/http2rpc/gotrpc/noauth/trpc.qqntv2.urlsign.UrlSign/GetSign" \
> +            -H "Content-Type: application/json" \
> +            -H 'x-oidb: {"uint32_command":"0x9b8e","uint32_service_type":1}' \
> +            -d "{\"url\":\"${url}\"}" | jq -er '.data.url'
> +        )
> +        curl -s -o "$out" "$signedUrl"
> +      '';
> +    };

```suggestion
    {
      url,
      hash,
    }:
    runCommandLocal "qq-${version}-src"
    {
      outputHash = hash;
      outputHashAlgo = "sha256";
      outputHashMode = "flat";
      nativeBuildInputs = [
        curl
        jq
        cacert
      ];
    }
    ''
      # https://github.com/flathub/com.qq.QQ/issues/274#issuecomment-5512982615
      signedUrl=$(
        curl -fsS -X POST "https://im.qq.com/http2rpc/gotrpc/noauth/trpc.qqntv2.urlsign.UrlSign/GetSign" \
          -H "Content-Type: application/json" \
          -H 'x-oidb: {"uint32_command":"0x9b8e","uint32_service_type":1}' \
          -d "{\"url\":\"${url}\"}" | jq -er '.data.url'
      )
      curl -s -o "$out" "$signedUrl"
    '';
```
