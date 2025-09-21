From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.makeAlias: init with by-name support
Date: Sun, 21 Sep 2025 15:12:41 +0000
Message-ID: <442066.rc2366271277@nixpkgs.nixlore.dev>
In-Reply-To: <442066.patch.8fad5a400674@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev> <442066.patch.8fad5a400674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066#discussion_r2366271277
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -365,6 +378,35 @@ rec {
> [...]
> +    let
> +      currentRelease = lib.versions.majorMinor lib.version;
> +    in
> +    self: name:
> +    {
> +      type,
> +      package ? null,
> +      reason ? null,

It would be nice to support multiple reasons, if we can ensure the interface remains convenient. I also think that we should ensure the reasons are structured by default rather than free‐form strings, because our existing throws are wildly inconsistent, and it’s much more convenient to write `unmaintained` than `unmaintained in Nixpkgs` but can give the wrong idea about upstream status.

Vague draft: `reason.broken = true; reason.unmaintained = true;` → “it was broken and unmaintained in Nixpkgs”? And then we could also have `reason.insecure = true;` or `reason.insecure = ["CVE1" "CVE2"];` or such, and of course `reason.custom = "I just really don’t like it";`.
