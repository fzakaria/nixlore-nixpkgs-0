From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tribler: init module
Date: Thu, 08 Jan 2026 14:59:27 +0000
Message-ID: <472113.rc2672697110@nixpkgs.nixlore.dev>
In-Reply-To: <472113.rc2669803490@nixpkgs.nixlore.dev>
References: <472113@nixpkgs.nixlore.dev> <472113.rc2669803490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472113#discussion_r2672697110
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tribler.nix b/nixos/modules/services/web-apps/tribler.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +      apiKey = mkOption {
> +        description = ''
> +          API Key for API. If set, add '?key=<yourkeyhere>' to end of web-gui url.
> +          ex: http://localhost:10099/ui/#/downloads/all?key=<yourkeyhere>.'';
> +        default = "";
> +        type = types.str;
> +      };

i guess so. Do you have an example of another service that does that I can look at?

I found that the upstream server generates a random string, and then when going to the web-gui I got errors about not being able to reach the service. I had to track down the issue in their github that explained why - hence the `?key=` example.

So I figured having it be blank to begin with to prevent that odd confusion for the user would be a better default.

The user could still set an APi key in the web-gui after launch though, so I could just have the service set the CORE_API_KEY as blank on startup and just not have the option listed here if that makes more sense?
