From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandora-launcher: init at 5.2.2
Date: Thu, 16 Apr 2026 11:18:12 +0000
Message-ID: <510425.rc3092773665@nixpkgs.nixlore.dev>
In-Reply-To: <510425.rc3092348431@nixpkgs.nixlore.dev>
References: <510425@nixpkgs.nixlore.dev> <510425.rc3092348431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510425#discussion_r3092773665
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandora-launcher/package.nix b/pkgs/by-name/pa/pandora-launcher/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +) "controllerSupport only has an effect on Linux.";
> +
> +assert lib.assertMsg (
> +  textToSpeechSupport -> stdenv.hostPlatform.isLinux
> +) "textToSpeechSupport only has an effect on Linux.";
> +
> +let
> +  pandora-launcher' = pandora-launcher-unwrapped.override { inherit msaClientID; };

I just inherited that from prismlauncher's wrapper.
