From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hare: modified hook: added support for tools; hare-update: init at 0.26.0.0
Date: Tue, 30 Jun 2026 18:20:09 +0000
Message-ID: <536666.rc3500980062@nixpkgs.nixlore.dev>
In-Reply-To: <536666.rc3494662989@nixpkgs.nixlore.dev>
References: <536666@nixpkgs.nixlore.dev> <536666.rc3494662989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536666#discussion_r3500980062
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haretoolshook/package.nix b/pkgs/by-name/ha/haretoolshook/package.nix
> @@ -0,0 +1,16 @@
> [...]
> +makeSetupHook {
> +  name = "hare-tools-hook";
> +  propagatedBuildInputs = [ hareHook ];
> +  __structuredAttrs = true;
> +  meta = {
> +    description = "Setup hook for the Hare tools";
> +    maintainers = with lib.maintainers; [ snifexx ];
> +    inherit (hareHook.meta) badPlatforms platforms;

Not a great precedent unfortunately. I would just leave `platforms` empty since this is just a build-time thing and its own host doesn't matter much. Either stdenv can run on it or this hook cannot be used.
