From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/traefik: refactor
Date: Thu, 22 Jan 2026 20:58:25 +0000
Message-ID: <482512.rc2718608871@nixpkgs.nixlore.dev>
In-Reply-To: <482512.rc2715134208@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev> <482512.rc2715134208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512#discussion_r2718608871
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -5,164 +5,430 @@
> [...]
> 
> -    users.users.traefik = {
> -      group = "traefik";
> -      home = cfg.dataDir;
> -      createHome = true;
> -      isSystemUser = true;
> -    };
> +    systemd.tmpfiles.settings."10-traefik" = mkMerge [

You were talking about just setting the dynamic directory under the hood, and using it in all cases - `dynamic.file`? Symlink to `dynamic.dir`. `dynamic.settings`? Write it to a file, symlink it to `dynamic.dir`.

This is probably not worth fussing over, but the main reason I had `extraFiles` separate was to keep it at the top level (`services.traefik.extraFiles`) since if used as intended, this would be repeated in the configuration a lot - again, this is probably not worth worrying about, but `services.traefik.dynamic.files` is longer to remember/takes up more visual space in the resulting configuration. The side benefit of this is that keeping it separate from the `dynamic` attribute set sets it apart from 1:1 translation to a custom integration with additional moving parts.

The other limitation of dropping `dynamic.settings` is that there isn't a simple migration path - before, a `mkRenamed` is automatically backwards compatible, whereas now a user has to get familiar with the new system, make sure it works with their setup, and choose a file name (`dynamic.files."name".settings`) before finishing the rebuild. I think it's a good idea to, at the very least, bring `dynamic.settings` back, which is the least likely to break peoples configs.

Hopefully I explained that well, let me know if it isn't clear.
