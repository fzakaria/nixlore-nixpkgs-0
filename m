From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradient: init at 2.0.0, gradient-cli: init at 2.0.0, nixos/gradient: init module
Date: Wed, 14 Oct 2026 11:12:04 +0000
Message-ID: <506976.rc4270015754@nixpkgs.nixlore.dev>
In-Reply-To: <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
References: <506976@nixpkgs.nixlore.dev> <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506976#discussion_r4270015754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gradient/worker.nix b/nixos/modules/services/continuous-integration/gradient/worker.nix
> @@ -0,0 +1,246 @@
> [...]
> +      type = lib.types.nullOr lib.types.path;
> +      default = null;
> +      description = ''
> +        File of token hashes required from connecting servers, with `peer_id:hash` per line and
> +        `#` starting a comment. Hashes are argon2 PHC strings or lowercase SHA-256 hex values of
> +        the tokens, for example from {command}`printf %s "$TOKEN" | sha256sum`. Use peer ID `*`
> +        to match any peer. Workers only read the file with {env}`GRADIENT_WORKER_DISCOVERABLE`
> +        set. Set it to `null` to accept every server, with a warning at start.

```suggestion
        A file of token hashes required from connecting servers, with `peer_id:hash` per line and `#` starting a comment.
        Hashes are either argon2 PHC strings or lowercase SHA-256 hex values of the token itself,
        for example {command}`printf %s "$TOKEN" | sha256sum`.
        Peer ID `*` can be used match any peer.
        Workers only read this file when {env}`GRADIENT_WORKER_DISCOVERABLE` is true.
        Set to `null` to accept every server, which is not recommended in a production setup.
```
