From: "taciturnaxolotl" <taciturnaxolotl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidraw: 1.6.6 -> 1.6.7, use system `aws-lc` and `oniguruma`
Date: Mon, 26 Oct 2026 00:32:01 +0000
Message-ID: <578754.rc4373114518@nixpkgs.nixlore.dev>
In-Reply-To: <578754.patch.d110951a851a@nixpkgs.nixlore.dev>
References: <578754@nixpkgs.nixlore.dev> <578754.patch.d110951a851a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578754#discussion_r4373114518
X-GitHub-Login: taciturnaxolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
> @@ -117,9 +117,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -      --replace-fail 'if !is_valid' 'if false'
> +    # Patch out required runtime dependencies to avoid downloading them
> +    # They are correctly linked during postInstall
> +    for os in linux macos; do
> +      for arch in x86_64 aarch64; do
> +        sed -i -z -E "s/\(\"$os\", \"$arch\"\) => vec!\[[^]]*\]/(\"$os\", \"$arch\") => vec![]/" src-tauri/build.rs
> +      done
> +    done

If upstream ever changes the code that sed is replacing there won't be a warning thrown when building the package which is not ideal. If we use `substituteInPlace --replace-fail` that should accomplish the same thing but fail nicely!

In 1.6.7 every target's data goes through a single call in `main`, so I think we can drop the match arms entirely and just stub out that call:
```suggestion
    # onnxruntime is provided by nixpkgs and linked in postInstall
    substituteInPlace src-tauri/build.rs \
      --replace-fail 'runtime_libraries(&target_os, &target_arch)' 'Vec::<(&str, &str, &str)>::new()'
```
