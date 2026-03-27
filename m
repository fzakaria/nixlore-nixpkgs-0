From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Fri, 27 Mar 2026 15:32:29 +0000
Message-ID: <503858.rc3001688549@nixpkgs.nixlore.dev>
In-Reply-To: <503858.rc3000353915@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.rc3000353915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3001688549
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/utils/genSecretsReplacement.nix b/nixos/tests/utils/genSecretsReplacement.nix
> @@ -0,0 +1,95 @@
> [...]
> +            else if isString v then
> +              ''"${v}"''
> +            else if true == v then
> +              "true"
> +            else if false == v then
> +              "false"
> +            else
> +              throw "unsupported type ${typeOf v}: ${(lib.generators.toPretty { }) v}";

I had no idea that existed!

For context, I took this function nearly verbatim from the [monica module](https://github.com/NixOS/nixpkgs/blob/1ca226caa7080a8e71cde0dec37ee1e94be8497d/nixos/modules/services/web-apps/monica.nix#L406-L424). It just felt natural to use a real life example here.
