From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Fri, 27 Mar 2026 15:20:08 +0000
Message-ID: <503858.rc3001622672@nixpkgs.nixlore.dev>
In-Reply-To: <503858.rc3000572370@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.rc3000572370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3001622672
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/utils/genSecretsReplacement.nix b/nixos/tests/utils/genSecretsReplacement.nix
> @@ -0,0 +1,95 @@
> [...]
> +      let
> +        expect = pkgs.writeText "expect" (builtins.toJSON test.expect);
> +      in
> +      ''
> +        with subtest("${name}"):
> +            machine.wait_for_unit("genJqTest-${name}.service")
> +            got = machine.succeed("cat /var/lib/genJqTest-${name}/file")
> +            print(got)

If one were to blindly copy paste this snippet then... I mean I can't do anything for them 😅
