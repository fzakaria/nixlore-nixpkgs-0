From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildHomeAssistantComponent: reintroduce nativeCheckInputs
Date: Fri, 26 Dec 2025 18:32:18 +0000
Message-ID: <473565.rc2648539855@nixpkgs.nixlore.dev>
In-Reply-To: <473565.rc2648439499@nixpkgs.nixlore.dev>
References: <473565@nixpkgs.nixlore.dev> <473565.rc2648439499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473565#discussion_r2648539855
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/moonraker/package.nix b/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
> @@ -23,6 +24,15 @@ buildHomeAssistantComponent rec {
>      hash = "sha256-3qxTigKBZ7maUylx0NCf70tURNUWFpo2TzgxnxqjUpA=";
>    };
>  
> +  patches = [
> +    # This patch is unreleased as of 1.11.1 but has been upstreamed in https://github.com/marcolivierarsenault/moonraker-home-assistant/pull/664
> +    (fetchpatch2 {
> +      name = "bump-deps-pr-664.patch";
> +      url = "https://github.com/marcolivierarsenault/moonraker-home-assistant/commit/17313f62b42a1ea2fa71d9368542ab117adf085a.patch";

I'll do the same here as you suggested for the other patch. I'll drop the patch into nixpkgs. I'll have to minimize then though, because I vaguely remember them being quite big.
