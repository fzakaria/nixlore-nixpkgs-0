From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Tue, 27 Oct 2026 16:40:11 +0000
Message-ID: <569488.rc4391460192@nixpkgs.nixlore.dev>
In-Reply-To: <569488.patch.9740488732ee@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.patch.9740488732ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4391460192
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/contracts/definitions/file-secrets.nix b/lib/contracts/definitions/file-secrets.nix
> @@ -0,0 +1,83 @@
> [...]
> +  # ```
> +  interface = {
> +    _file = ./file-secrets.nix;
> +    options = {
> +      request = mkOption {
> +        description = "Request of the file secrets contract: the consumer states the file permissions it needs.";
> +        type = types.submodule {
> +          options = {

is this not specific at least to nixos (/ finix?), while it might also be preferable to have this handled in systemd rather than by the provider? (in which case, how much of this might even be left...? - @lassulus would like throw out mode + owner + group)
