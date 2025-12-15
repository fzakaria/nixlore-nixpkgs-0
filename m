From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audibleplanets: init at 1.2.3a
Date: Mon, 15 Dec 2025 16:31:35 +0000
Message-ID: <471030.rc2620081017@nixpkgs.nixlore.dev>
In-Reply-To: <471030.r3579078385@nixpkgs.nixlore.dev>
References: <471030@nixpkgs.nixlore.dev> <471030.r3579078385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471030#discussion_r2620081017
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audibleplanets/package.nix b/pkgs/by-name/au/audibleplanets/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +
> +  meta = {
> +    description = "An expressive, quasi-Ptolemaic semi-modular synthesizer";
> +    homepage = "https://github.com/gregrecco67/AudiblePlanets";
> +    platforms = lib.platforms.linux;
> +    license = with lib.licenses; [ gpl3Plus ];
> +    maintainers = [ lib.maintainers.mrtnvgr ];
> +    mainProgram = lib.optionalString buildStandalone "audibleplanets";

I think that `meta.mainProgram` shouldn't be empty when `buildStandalone` is `false`. I think you should optionally set it.
