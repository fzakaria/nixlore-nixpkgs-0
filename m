From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Fri, 31 Oct 2025 09:08:22 +0000
Message-ID: <437667.rc2480630683@nixpkgs.nixlore.dev>
In-Reply-To: <437667.patch.b574e175e39b@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev> <437667.patch.b574e175e39b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#discussion_r2480630683
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -245,6 +269,25 @@ in
>    };
> 
>    config = lib.mkIf (enabledInstances != { }) {
> +    warnings = [
> +      "RuntimeDirectory is going to be migrated from `anubis` to `anubis/anubis-<instance name>`, update BIND and METRICS_BIND to ${runtimeDirectoryPrefix "<instance name>"} if using unix sockets"
> +    ];

Sorry, I've just realised I've made a review mistake here.  We shouldn't produce warnings that users can't do anything about, because this can lead to [alarm fatigue](https://en.wikipedia.org/wiki/Alarm_fatigue) where users get used to ignoring warnings.  Could you make it so that the warning is only shown if the update hasn't been done?
