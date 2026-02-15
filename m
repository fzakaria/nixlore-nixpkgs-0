From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] balatro-mod-manager: init at 0.4.0
Date: Sun, 15 Feb 2026 03:29:09 +0000
Message-ID: <488158.rc2808455328@nixpkgs.nixlore.dev>
In-Reply-To: <488158.patch.4fba5ba083c9@nixpkgs.nixlore.dev>
References: <488158@nixpkgs.nixlore.dev> <488158.patch.4fba5ba083c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488158#discussion_r2808455328
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro-mod-manager/package.nix b/pkgs/by-name/ba/balatro-mod-manager/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  checkFlags = [
> +    # skip tests that depend on networking
> +    "--skip paging_stops_when_cursor_is_none"
> +    "--skip apply_changed_updates_and_deletes"
> +    # skip tests that looks for CA certificates
> +    "--skip test_is_installed_with_no_dir"
> +    "--skip test_mod_installer_new"
> +    # skip tests that rely on local env variables

Can we set these environment variables in the derivation? Or is this the test that depends on the test order?
