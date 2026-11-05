From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Thu, 05 Nov 2026 20:02:55 +0000
Message-ID: <569488.rc4485400337@nixpkgs.nixlore.dev>
In-Reply-To: <569488.rc4391913970@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.rc4391913970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4485400337
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/contracts/definitions/file-secrets.nix b/lib/contracts/definitions/file-secrets.nix
> @@ -0,0 +1,83 @@
> [...]
> +  #     default = { };
> +  #     type = types.submodule {
> +  #       options.owner = mkOption { default = cfg.user; };
> +  #     };
> +  #   };
> +  # }
> +  # ```
> +  interface = {

so, the point is to type interactions between providers and consumers, so at some point, options we create at them will involve contract-backed types, i think.

i tried a [few attempts](https://claude.ai/code/session_01C1cyFmsXJdW4oEaqPAdXBz) to try and move invocations around in this direction, and while an apples-to-apples comparison would maybe balloon scope here toward 506343, i haven't quite found something that seemed to compare in terms of brevity (weighted in order of expected frequency: call sites (e.g. `nixos/tests/stash.nix`) > consumers (e.g. `nixos/modules/services/web-apps/stash.nix`) > providers (e.g. `nixos/modules/testing/hardcoded-secret.nix`) > contracts (e.g. `lib/contracts/definitions/file-secrets.nix`).

one _[can](https://github.com/NixOS/nixpkgs/compare/master...KiaraGrouwstra:contracts-ns-nested-oneof#diff-d6cf58f7f08e0e92431ce15bbb29fab824fd2b0b30b2219bd77fd42dc15e5786)_ have the contracts defined in option space, tho this quickly comes with more opinions (`nixos/` space sounds not intended for reuse elsewhere, fixed locations in option space would be claimed, if `meta` is used then other consuming environments would need that defined as well).
