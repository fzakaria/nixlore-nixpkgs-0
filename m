From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Mon, 02 Nov 2026 16:20:09 +0000
Message-ID: <569488.rc4444815675@nixpkgs.nixlore.dev>
In-Reply-To: <569488.rc4391460192@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.rc4391460192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4444815675
X-GitHub-Login: KiaraGrouwstra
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

> another question from lassulus: doesn't nixos already use systemd LoadCredential or tmpfiles.d for secrets?

i think the premise behind this question is: if these formats might already consume given types/formats, what point is there in standardizing?
to this, i'd say that these are a downstream use-case that might use given types/formats, perhaps similar to how `response` might offer a given type - but having use-cases is a prerequisite to contracts adding value, with in these cases standardizing the request type as the value (for this PR so far - the follow-up would add default providers to contracts).
that maybe brings this down to:

> it might also be preferable to have this handled in systemd rather than by the provider? (in which case, how much of this might even be left...? - @lassulus would like throw out mode + owner + group)

`LoadCredential` I would see as a downstream use-case common to this kind of contract in NixOS, while `tmpfiles.d` would seem like one potential provider. as such, i think these in fact strengthen the case for the contract, in the sense neither subsume its function. permissions seem handled differently in `tmpfiles.d`, [age/sops](https://gist.github.com/KiaraGrouwstra/d44171f5f8482f7c480c66686866cd4a#file-usage-without-contracts-nix), `pkgs.writeText`, as well as in clients to vault/openbao, which is exactly the point - we have a case where we can factor logic between consumers vs providers, and might as well take it.

> is this not specific at least to nixos (/ finix?)

this point i can maybe make more clear, i'll push an update on this
