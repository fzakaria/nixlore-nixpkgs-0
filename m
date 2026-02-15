From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various repart image simplifications
Date: Sun, 15 Feb 2026 18:24:09 +0000
Message-ID: <485954.rc2809789997@nixpkgs.nixlore.dev>
In-Reply-To: <485954.rc2751421005@nixpkgs.nixlore.dev>
References: <485954@nixpkgs.nixlore.dev> <485954.rc2751421005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485954#discussion_r2809789997
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/appliance-repart-image-verity-store.nix b/nixos/tests/appliance-repart-image-verity-store.nix
> @@ -74,17 +69,21 @@
> [...]
>      };
>  
> +  nodes.machine = {
> +    system.image.version = "1";
> +  };
> +
> +  # Test that building without a version number works
> +  nodes.without-version = { };

I think the comment above the line explains it well, and the test driver seems to be eager enough to evaluate it nevertheless.

But as the test script does not seem to depend on version to be set, simply removing it from `nodes.machine` seems to be a simpler way to test pretty much the same thing.
