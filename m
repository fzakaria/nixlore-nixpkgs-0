From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Fri, 27 Mar 2026 11:56:28 +0000
Message-ID: <503858.rc3000581641@nixpkgs.nixlore.dev>
In-Reply-To: <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3000581641
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/utils/genSecretsReplacement.nix b/nixos/tests/utils/genSecretsReplacement.nix
> @@ -0,0 +1,95 @@
> [...]
> +            machine.wait_for_unit("genJqTest-${name}.service")
> +            got = machine.succeed("cat /var/lib/genJqTest-${name}/file")
> +            print(got)
> +            got = format(got)
> +            with open("${expect}", "r") as file:
> +                expect = json.loads(file.read())
> +            if got != expect:
> +                raise Exception(f"Unexpected file:\ngot={got}\n!=\nexpect={expect}")

here i also worry if sensitive info could be exposed
