From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Mon, 20 Apr 2026 17:53:22 +0000
Message-ID: <503858.rc3112633649@nixpkgs.nixlore.dev>
In-Reply-To: <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3112633649
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/utils/genSecretsReplacement.nix b/nixos/tests/utils/genSecretsReplacement.nix
> @@ -0,0 +1,174 @@
> [...]
> +                key = split[0]
> +                value = split[1]
> +                if len(value) >= 2 and value[0] == '"' and value[-1] == '"':
> +                    value = json.loads(value)
> +                elif value == "true":
> +                    value = True
> +                elif value == "false":
> +                    value = False

as above, maybe we could conflate true/false handling, particularly with the `json` library already in scope?
