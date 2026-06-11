From: "Seudonym" <Seudonym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: fix defaults config and use PATCH for settings
Date: Thu, 11 Jun 2026 09:40:42 +0000
Message-ID: <529449.rc3394847956@nixpkgs.nixlore.dev>
In-Reply-To: <529449.rc3394697002@nixpkgs.nixlore.dev>
References: <529449@nixpkgs.nixlore.dev> <529449.rc3394697002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529449#discussion_r3394847956
X-GitHub-Login: Seudonym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -309,14 +309,39 @@ let
>            "folders"
>            "devices"
>            "guiPasswordFile"
> +          "defaults"
>          ])
>          (map (subOption: ''
> -          curl -X PUT -d ${
> +          curl -X PATCH -d ${


From the linked issue
> Related to https://github.com/NixOS/nixpkgs/issues/428808, which documents that services.syncthing.settings is applied via naive PUT /rest/config/<subOption> calls, causing entire sub-config objects (e.g. gui) to be replaced rather than merged, leading to unintended loss of configuration.

using PUT replaces the the entire object, but PATCH merges it.
