From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/utils: add regressions tests to genJqSecretsReplacement
Date: Mon, 02 Mar 2026 20:52:22 +0000
Message-ID: <495933.rc2874617054@nixpkgs.nixlore.dev>
In-Reply-To: <495933.patch.15c8fb2585ee@nixpkgs.nixlore.dev>
References: <495933@nixpkgs.nixlore.dev> <495933.patch.15c8fb2585ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495933#discussion_r2874617054
X-GitHub-Login: ambroisie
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

How about a more structured test, having `expect` be a structured value and `got = json.reads(...)`?
