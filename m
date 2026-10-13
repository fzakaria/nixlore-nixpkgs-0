From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocqPackages.CertiRocq fix dependency
Date: Tue, 13 Oct 2026 12:51:48 +0000
Message-ID: <573561.rc4258843024@nixpkgs.nixlore.dev>
In-Reply-To: <573561.rc4258525837@nixpkgs.nixlore.dev>
References: <573561@nixpkgs.nixlore.dev> <573561.rc4258525837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573561#discussion_r4258843024
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/wasmcert/default.nix b/pkgs/development/rocq-modules/wasmcert/default.nix
> @@ -30,8 +30,8 @@ mkCoqDerivation {
>      lib.switch
>        [ coq.coq-version mathcomp-boot.version ]
>        [
> -        (case (lib.versions.range "9.0" "9.2") (lib.versions.range "2.4" "2.6") "2.2.1")
> -        (case (lib.versions.range "8.20" "9.1") (lib.versions.range "2.4" "2.5") "2.2.0")
> +        (case (lib.versions.range "8.20" "9.1") (lib.versions.range "2.4" "2.5") "2.2.0") # CertiRocq 9.1 needs 2.2.0
> +        (case (lib.versions.range "9.1" "9.2") (lib.versions.range "2.4" "2.6") "2.2.1")

> can I still set WasmCert = 2.2.1 and Rocq = 9.1 in CertiRocq's CI bundle?

Yes, this is a `defaultVersion`, only used in the absence of overriding of `version`.

> compcert is not yet available for 9.3. Is it recommended to just use a generous upper bound?

As you want, I'm not sure we have a policy. If you expect it to work (for instance because it work with current master branch of compcert) that could make sense I guess.
