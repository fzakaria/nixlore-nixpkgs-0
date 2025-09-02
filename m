From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Tue, 02 Sep 2025 20:23:35 +0000
Message-ID: <437667.rc2317078649@nixpkgs.nixlore.dev>
In-Reply-To: <437667.rc2313135055@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev> <437667.rc2313135055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#discussion_r2317078649
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -245,6 +263,25 @@ in
>    };
> 
>    config = lib.mkIf (enabledInstances != { }) {
> +    warnings = [
> +      "RuntimeDirectory is going to be migrated from `anubis` to `anubis/anubis-<instance name>`, update BIND and METRICS_BIND to /run/anubis/anubis-<instance name>"
> +    ];

Actually I have a doubt we should rely on `system.nixos.release` according to https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions.

My understanding is:

1. Merge warnings but no breaking change in the `master`.
2. Because the change is qualified as "acceptable for release", it may be backported to the release branch.
3. Merge the breaking change in `master` eventually.

Am I correct?
