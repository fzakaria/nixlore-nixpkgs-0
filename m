From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Thu, 02 Apr 2026 22:50:41 +0000
Message-ID: <506150.rc3030716743@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3030716743
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  version = "2026.03";
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "mpm";
> +  inherit version;
> +
> +  src = fetchurl {
> +    url = "https://ssd.mathworks.com/supportfiles/downloads/mpm/${version}/maca64/mpm";

The derivation uses `version = "2026.03"` for the download URL, but tests appear to expect `2026.3`. If upstream’s canonical version string is `2026.3`, consider setting `version` to that and using a separate variable (e.g., `downloadVersion`) for the URL path, to avoid inconsistent versioning throughout the package.
```suggestion
  version = "2026.3";
  downloadVersion = "2026.03";
in
stdenv.mkDerivation (finalAttrs: {
  pname = "mpm";
  inherit version;

  src = fetchurl {
    url = "https://ssd.mathworks.com/supportfiles/downloads/mpm/${downloadVersion}/maca64/mpm";
```
