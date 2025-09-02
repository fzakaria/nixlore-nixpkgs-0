From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Tue, 02 Sep 2025 10:53:45 +0000
Message-ID: <437667.rc2315720163@nixpkgs.nixlore.dev>
In-Reply-To: <437667.rc2313135055@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev> <437667.rc2313135055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#discussion_r2315720163
X-GitHub-Login: KFearsoff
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

Should be fine. `lib.versionAtLeast` is a wrapper around `builtins.compareVersions`, which uses the algorithm from here: https://nix.dev/manual/nix/2.30/command-ref/nix-env/upgrade#versions

So as awkward as it is, it would compare `24.11 > 24.05` like `2 == 2, 4 == 4, 1 > 0`, and it would compare `25.05 > 24.11` like `2 == 2, 5 > 4`, so it should indeed work.
