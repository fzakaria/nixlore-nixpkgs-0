From: "ozozka" <ozozka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] google-fonts: 0-unstable-2026-03-13 -> 0-unstable-2026-11-08
Date: Wed, 25 Nov 2026 09:20:52 +0000
Message-ID: <586187.rc4692762523@nixpkgs.nixlore.dev>
In-Reply-To: <586187.rc4653715498@nixpkgs.nixlore.dev>
References: <586187@nixpkgs.nixlore.dev> <586187.rc4653715498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586187#discussion_r4692762523
X-GitHub-Login: ozozka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-fonts/package.nix b/pkgs/by-name/go/google-fonts/package.nix
> @@ -66,7 +69,17 @@ stdenvNoCC.mkDerivation {
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version=branch"
> +      "--version-regex=(0-unstable-.*)"
> +    ];
> +  };

Yes, I tested it. The regex isn't matched against tags or branches. With `--version=branch`, nix-update generates version candidates for the latest commit, like `0.4.9-unstable-<date>` (from the old axisregistry tags) and `0-unstable-<date>`. Since it uses `re.match`, the regex only keeps the `0-unstable` one.

With the regex (`maintainers/scripts/update.nix`):
```diff
-  version = "0-unstable-2026-11-08";
+  version = "0-unstable-2026-11-24";
-    rev = "5bb28733cec313b63fbd415b574b5ae35c8aa8b8";
-    hash = "sha256-jhJHGJNm3pPqDDcGr7y2oc9esVmCmBrS0xxY9KMfhuM=";
+    rev = "83c62e30d87daa70216dab6b984d00d20d96d585";
+    hash = "sha256-cznPLGKagiV1JI+dWW/XVci8Q/nj1g0DsPFb9oPJ1eE=";
```
Without it:
```diff
-  version = "0-unstable-2026-11-08";
+  version = "0.4.9-unstable-2026-11-24";
```
