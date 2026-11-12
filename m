From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Thu, 12 Nov 2026 21:47:39 +0000
Message-ID: <569488.rc4556775633@nixpkgs.nixlore.dev>
In-Reply-To: <569488.rc4391460192@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.rc4391460192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4556775633
X-GitHub-Login: ibizaman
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

I agree that systemd handles this but the goal here is not to pick a side for systemd or not, it is to improve existing use cases. I mean, the problem of setting the owner and group on a file exists right now. I see those concerns as orthogonal.
