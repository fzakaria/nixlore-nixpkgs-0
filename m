From: "just1602" <just1602@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken-string-escape
Date: Tue, 23 Dec 2025 21:03:26 +0000
Message-ID: <473065.rc2644257137@nixpkgs.nixlore.dev>
In-Reply-To: <473065.rc2639115622@nixpkgs.nixlore.dev>
References: <473065@nixpkgs.nixlore.dev> <473065.rc2639115622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473065#discussion_r2644257137
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
> @@ -48,7 +48,7 @@ in
>            healthCheckTimeout = 60;
>            models = {
>              "some-model" = {
> -              cmd = "$\{llama-server\} --port ''\${PORT} -m /var/lib/llama-cpp/models/some-model.gguf -ngl 0 --no-webui";
> +              cmd = "''\${llama-server} --port ''\${PORT} -m /var/lib/llama-cpp/models/some-model.gguf -ngl 0 --no-webui";

If I remove the double single quote, I get the following error:

```
nixpkgs on  HEAD (c18ad64) [!] took 20s
❯ nix-instantiate --parse nixos/modules/services/networking/llama-swap.nix
error: undefined variable 'llama-server'
       at /home/goldman/dev/nixpkgs/nixos/modules/services/networking/llama-swap.nix:51:25:
           50|             "some-model" = {
           51|               cmd = "\${llama-server} --port \${PORT} -m /var/lib/llama-cpp/models/some-model.gguf -ngl 0 --no-webui";
             |                         ^
           52|               aliases = [
nixpkgs on  HEAD (c18ad64) [!]
```

This kind of weird, because it's a `lib.literalExpression`, does this mean nix evaluate it?

---

This is also weird that `llama-server` is the one being undefined, because if you look at the whole literalExpression, `llama-server` is defined in the `let` section:

```
        let
          llama-cpp = pkgs.llama-cpp.override { rocmSupport = true; };
          llama-server = lib.getExe' llama-cpp "llama-server";
        in
        {
          healthCheckTimeout = 60;
          models = {
            "some-model" = {
              cmd = "\${llama-server} --port \${PORT} -m /var/lib/llama-cpp/models/some-model.gguf -ngl 0 --no-webui";
              aliases = [
                "the-best"
              ];
            };
            "other-model" = {
              proxy = "http://127.0.0.1:5555";
              cmd = "$\{llama-server\} --port 5555 -m /var/lib/llama-cpp/models/other-model.gguf -ngl 0 -c 4096 -np 4 --no-webui";
              concurrencyLimit = 4;
            };
          };
        };
      '';
```
