From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config: document more options
Date: Mon, 10 Aug 2026 12:10:45 +0000
Message-ID: <551094.c5239920662@nixpkgs.nixlore.dev>
In-Reply-To: <551094@nixpkgs.nixlore.dev>
References: <551094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551094#issuecomment-5239920662
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fyi: I also created this table now with rough estimate of usages via github search:

The ones with `freeform` high up should be converted first probably because they are used most. (Some numbers maybe inflated)

Read the numbers themselves with skepticism; I have only included them to give us some feeling for popularity-rank.  

| Attribute | Kind | Type | Merge | Downstream |
| --- | --- | --- | --- | --- |
| `allowUnfree` | option | `Bool` | equal only | ~62976 |
| `pulseaudio` | freeform | `Bool` | rejects | ~42496 |
| `permittedInsecurePackages` | freeform | `[String]`, name with version | rejects | 8512 |
| `packageOverrides` | freeform | `pkgs -> {String: Drv}` | rejects | ~8384 |
| `allowUnfreePredicate` | freeform | `Drv -> Bool` | rejects | 7504 |
| `cudaSupport` | option | `uniq Bool` | rejects | ~6784 |
| `gitConfig` | option | `{String: {String: Any}}` | merges | ~3616 |
| `allowBroken` | option | `Bool` | equal only | 3304 |
| `android_sdk.accept_license` | freeform | `Bool` | rejects | 1920 |
| `rocmSupport` | option | `uniq Bool` | rejects | ~1872 |
| `allowUnsupportedSystem` | option | `Bool` | equal only | 1736 |
| `cudaCapabilities` | option | `[String]` | merges | 1708 |
| `allowAliases` | option | `Bool` | equal only | 1412 |
| `nvidia.acceptLicense` | freeform | `Bool` | rejects | 836 |
| `allowUnfreePackages` | option | `[String]` | merges | 395 |
| `allowInsecurePredicate` | freeform | `Drv -> Bool` | rejects | 328 |
| `checkMeta` | option | `Bool` | equal only | ~293 |
| `inHydra` | freeform | `Bool` | rejects | 291 |
| `contentAddressedByDefault` | option | `uniq Bool` | rejects | 214 |
| `segger-jlink.acceptLicense` | freeform | `Bool` | rejects | 207 |
| `doCheckByDefault` | option | `uniq Bool` | rejects | 197 |
| `joypixels.acceptLicense` | freeform | `Bool` | rejects | 187 |
| `cudaForwardCompat` | option | `Bool` | equal only | 166 |
| `replaceStdenv` | option | `(pkgs -> Drv)?` | equal only | 140 |
| `hashedMirrors` | option | `[String]` | merges | 127 |
| `input-fonts.acceptLicense` | freeform | `Bool` | rejects | 123 |
| `perlPackageOverrides` | freeform | `pkgs -> {String: Drv}` | rejects | 120 |
| `enableParallelBuildingByDefault` | option | `uniq Bool` | rejects | 107 |
| `structuredAttrsByDefault` | option | `uniq Bool` | rejects | 102 |
| `handleEvalIssue` | freeform | `String -> String -> a` | rejects | 95 |
| `showDerivationWarnings` | option | `[enum "maintainerless"]` | merges | 95 |
| `allowlistedLicenses` | freeform | `[License]` | rejects | 94 |
| `strictDepsByDefault` | option | `uniq Bool` | rejects | 90 |
| `rewriteURL` | option | `(String -> String?)?` | equal only | 88 |
| `virtualbox.enableExtensionPack` | freeform | `Bool` | rejects | 82 |
| `oraclejdk.accept_license` | freeform | `Bool` | rejects | 75 |
| `configurePlatformsByDefault` | option | `uniq Bool` | rejects | 75 |
| `blocklistedLicenses` | freeform | `[License]` | rejects | 73 |
| `whitelistedLicenses` | freeform | `[License]` | rejects | 70 |
| `allowVariants` | option | `Bool` | equal only | 68 |
| `replaceBootstrapFiles` | option | `{String: Drv} -> {String: Drv}` | merges | 67 |
| `blacklistedLicenses` | freeform | `[License]` | rejects | 67 |
| `warnUndeclaredOptions` | option | `Bool` | equal only | 64 |
| `checkMetaRecursively` | freeform | `Bool` | rejects | 64 |
| `allowDeprecatedx86_64Darwin` | option | `Bool \| "force"` | equal only | 59 |
| `gitConfigFile` | option | `Path?` | equal only | 58 |
| `chromium.enableWideVine` | freeform | `Bool` | rejects | 54 |
| `allowNonSourcePredicate` | freeform | `Drv -> Bool` | rejects | 52 |
| `allowNonSource` | freeform | `Bool` | rejects | 52 |
| `sc2-headless.accept_license` | freeform | `Bool` | rejects | 50 |
| `microsoftVisualStudioLicenseAccepted` | option | `Bool` | equal only | 39 |
| `xxe-pe.acceptLicense` | freeform | `Bool` | rejects | 34 |
| `recursionMode` | option | `uniq enum "hydra" \| "eval" \| "search"` | rejects | 33 |
| `dyalog.acceptLicense` | freeform | `Bool` | rejects | 32 |
| `firefox.enableAdobeFlash` | freeform | `Bool` | rejects | 29 |
| `allowBrokenPredicate` | freeform | `Drv -> Bool` | rejects | 26 |
| `st.patches` | freeform | `[Path]` | rejects | ~23 |
| `fetchedSourceNameDefault` | option | `uniq enum "source" \| "versioned" \| "full"` | rejects | 22 |
| `attrPathsDisallowedForInternalUse` | option | `[{attrPath: [String]; reason: String?}]` | merges | 21 |
| `npmRegistryOverrides` | option | `{String: String}` | merges | 20 |
| `npmRegistryOverridesString` | option | `String`, JSON, checked | equal only | 16 |
| `kodi.enableAdvancedLauncher` | freeform | `Bool` | rejects | 16 |
| `dwm.patches` | freeform | `[Path]` | rejects | ~14 |
| `dmenu.patches` | freeform | `[Path]` | rejects | ~8 |
| `retroarch.enableAll` | freeform | `Bool` | rejects | 0 |


- `rejects` means the merge function throws on any second definition. It throws
  even when both definitions carry the same value.
- `equal only` means the merge function accepts two equal definitions.
- `merges` means the merge function combines the definitions. (As usual) Lists concatenate.
  Attribute sets merge. Functions merge pointwise, etc.
