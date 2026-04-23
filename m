From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave-origin: init at 1.91.157
Date: Thu, 23 Apr 2026 17:49:49 +0000
Message-ID: <511131.rc3132726992@nixpkgs.nixlore.dev>
In-Reply-To: <511131.patch.2b8106a310a3@nixpkgs.nixlore.dev>
References: <511131@nixpkgs.nixlore.dev> <511131.patch.2b8106a310a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511131#discussion_r3132726992
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brave-origin/update.sh b/pkgs/by-name/br/brave-origin/update.sh
> @@ -0,0 +1,90 @@
> [...]
> +    echo "Missing expected asset: $1" >&2
> +    exit 1
> +  fi
> +}
> +
> +requireAsset "brave-origin-nightly_${latestVersion}_amd64.deb"
> +requireAsset "brave-origin-v${latestVersion}-darwin-arm64.zip"
> +requireAsset "brave-origin-v${latestVersion}-darwin-x64.zip"

Upstream publishes Darwin assets intermittently, so these two lines will occasionally refuse to run. For example, running the updater today (v1.91.102) returns an error:

```
$ ./update.sh
Missing expected asset: brave-origin-v1.91.102-darwin-arm64.zip
```

Last 26 brave-origin-nightly releases on `brave/brave-browser`:

| Tag | arm64-darwin | x64-darwin |
|---|:-:|:-:|
| v1.91.102 (latest) | missing | missing |
| v1.91.100 | present | present |
| v1.91.98 | present | present |
| v1.91.95 | present | present |
| v1.91.92 | present | present |
| v1.91.90 | missing | missing |
| v1.91.83 | present | present |
| v1.91.80 | missing | present |
| v1.91.73 | present | present |
| v1.91.71 (this PR) | present | present |
| v1.91.68 ... v1.91.50 | present | present |
| v1.91.47 | missing | missing |
| v1.91.43 ... v1.91.27 | present | present |
| v1.91.20 | missing | present |
| v1.91.19 ... v1.91.7 | present | present |

Strangely, the drops are sporadic/random (v1.91.47, .90, .102 both missing; v1.91.20 and .80 arm64 only). Almost certainly a CI/publish miss on Brave's side, worth surfacing since it will bite the updater again. Suggest mirroring the optional `hasAsset` pattern used for `Aarch64` so the two Darwin assets get included in `allArchives` only when they actually exist.

```diff
 requireAsset "brave-origin-nightly_${latestVersion}_amd64.deb"
-requireAsset "brave-origin-v${latestVersion}-darwin-arm64.zip"
-requireAsset "brave-origin-v${latestVersion}-darwin-x64.zip"

 if hasAsset "brave-origin-nightly_${latestVersion}_arm64.deb"; then
   hashAarch64="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "https://github.com/brave/brave-browser/releases/download/v${latestVersion}/brave-origin-nightly_${latestVersion}_arm64.deb")")"
 fi

 hashAmd64="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "https://github.com/brave/brave-browser/releases/download/v${latestVersion}/brave-origin-nightly_${latestVersion}_amd64.deb")")"
-hashAarch64Darwin="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "https://github.com/brave/brave-browser/releases/download/v${latestVersion}/brave-origin-v${latestVersion}-darwin-arm64.zip")")"
-hashAmd64Darwin="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "https://github.com/brave/brave-browser/releases/download/v${latestVersion}/brave-origin-v${latestVersion}-darwin-x64.zip")")"
+
+if hasAsset "brave-origin-v${latestVersion}-darwin-arm64.zip"; then
+  hashAarch64Darwin="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "https://github.com/brave/brave-browser/releases/download/v${latestVersion}/brave-origin-v${latestVersion}-darwin-arm64.zip")")"
+fi
+
+if hasAsset "brave-origin-v${latestVersion}-darwin-x64.zip"; then
+  hashAmd64Darwin="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "https://github.com/brave/brave-browser/releases/download/v${latestVersion}/brave-origin-v${latestVersion}-darwin-x64.zip")")"
+fi
```

This guards the two heredoc blocks that emit the `aarch64-darwin` and `x86_64-darwin` entries into `allArchives`, so missing-asset releases produce a valid `package.nix` with only the platforms upstream actually shipped.
