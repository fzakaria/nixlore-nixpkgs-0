From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/utils: add regressions tests to genJqSecretsReplacement
Date: Mon, 02 Mar 2026 21:14:55 +0000
Message-ID: <495933.rc2874697368@nixpkgs.nixlore.dev>
In-Reply-To: <495933.rc2874617054@nixpkgs.nixlore.dev>
References: <495933@nixpkgs.nixlore.dev> <495933.rc2874617054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495933#discussion_r2874697368
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/utils/genJqSecretsReplacement.nix b/nixos/tests/utils/genJqSecretsReplacement.nix
> @@ -0,0 +1,131 @@
> [...]
> +          got = machine.succeed("cat /var/lib/genJqTest-${name}/file")
> +          print(got)
> +          if "_secret" in got:
> +              raise Exception("Found _secret in file")
> +          expect = [${lib.concatMapStringsSep "," (x: ''"${x}"'') (test.expect or [ ])}]
> +          for e in expect:
> +              if e not in got:
> +                 raise Exception(f"Did not find {e}")

I thought about that but then I didn't really see how this would work with not json values. At least without making the code horrendous.

For a concrete example, the monica module uses a key-value style function. https://github.com/NixOS/nixpkgs/blob/be9efab25b4164ab2ad0502cb5ca99ad321e52fc/nixos/modules/services/web-apps/monica.nix#L406-L424 `json.reads` won't work on those.
