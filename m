From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: add rest options
Date: Fri, 26 Dec 2025 00:29:25 +0000
Message-ID: <473479.c3691852805@nixpkgs.nixlore.dev>
In-Reply-To: <473479@nixpkgs.nixlore.dev>
References: <473479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473479#issuecomment-3691852805
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will giving it a default of {} still have the env variables included with
their defaults?

On Thu, Dec 25, 2025, 4:27 PM Markus Kowalewski ***@***.***>
wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In nixos/modules/services/computing/slurm/slurm.nix
> <https://github.com/NixOS/nixpkgs/pull/473479#discussion_r2647336879>:
>
> >
> -    };
> +          environment = {
> +            SLURM_JWT = "daemon";
>
> ... I get the error error: The option
> 'nodes.rest.services.slurm.rest.environment' was accessed but has no value
> defined. Try setting the option.
>
> The option needs a default to work without any explicit settings:
>
>  type = lib.types.submodule {
>             default = {};
>             freeformType = with lib.types; attrsOf str;
>             ...
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/473479#discussion_r2647336879>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ARIRVSXMY6LKNEGWH36HWHT4DR6G7AVCNFSM6AAAAACPZZL4FCVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMZTMMJSGU4DAMRYGY>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
