From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm-tt-plugin: init at 0.1.0-unstable-2026-10-09
Date: Sat, 10 Oct 2026 20:29:00 +0000
Message-ID: <569767.rc4239103930@nixpkgs.nixlore.dev>
In-Reply-To: <569767.patch.94911f84bd65@nixpkgs.nixlore.dev>
References: <569767@nixpkgs.nixlore.dev> <569767.patch.94911f84bd65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569767#discussion_r4239103930
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm-tt-plugin/default.nix b/pkgs/development/python-modules/vllm-tt-plugin/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +    homepage = "https://github.com/tenstorrent/vllm-tt-plugin";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ liberodark ];
> +    platforms = lib.platforms.linux;
> +    broken =
> +      !(lib.elem vllmVersion [
> +        "0.29"
> +      ]);

```suggestion
    problems = let
      supportedVllmVersions = [
        "0.29.0"
      ];
      incompatibleVllm = !(lib.elem vllmVersion supportedVllmVersions);
    in
      lib.optionalAttrs incompatibleVllm {
        kind = "broken";
        message = ''
          This version of vllm (${vllmVersion}) is incompatible with vllm-tt-plugin.
          Supported versions: ${lib.concatStringsSep " " supportedVllmVersions}
        '';
      };
```
