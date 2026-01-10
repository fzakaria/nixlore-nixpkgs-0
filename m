From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 12:56:58 +0000
Message-ID: <478575.rc2678635332@nixpkgs.nixlore.dev>
In-Reply-To: <478575.patch.f55d624a637f@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.patch.f55d624a637f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678635332
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/default.nix b/pkgs/applications/editors/jetbrains/builder/default.nix
> @@ -6,82 +6,63 @@
> [...]
> +      "product"
> +      "productShort"
> +      "wmClass"
> +      "libdbm"
> +      "fsnotifier"
> +      "extraLdPath"
> +      "extraWrapperArgs"
> +    ];

Hm. This intuitively _feels_  a bit ugly, but I get why you've taken this approach... I currently don't have a better suggestion.

If the goal is being DRY, you either do this or have both implementations `import ./exclude-drv-arg-names.nix`. If the goal is to be explicit about which args each implementation expects, then calling code would need to apply args conditionally.

---

Maybe related:

> This also makes me question: does the current structure (common builder -> calls platform base builder) make more sense than the alternative (platform builder -> calls common base builder)... What do you think?
