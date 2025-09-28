From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gemini-cli-bin: 0.6.0 -> 0.6.1
Date: Sun, 28 Sep 2025 07:31:58 +0000
Message-ID: <446606.rc2384835472@nixpkgs.nixlore.dev>
In-Reply-To: <446606.rc2384395596@nixpkgs.nixlore.dev>
References: <446606@nixpkgs.nixlore.dev> <446606.rc2384395596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446606#discussion_r2384835472
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli-bin/package.nix b/pkgs/by-name/ge/gemini-cli-bin/package.nix
> @@ -36,11 +33,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +    runHook preInstallCheck
> +
> +    [[ "$("$out/bin/gemini" mcp list)" == 'No MCP'* ]]
> +
> +    runHook postInstallCheck
> +  '';
> +
> +  passthru.updateScript = nix-update-script {

I agree. I would also use single quotes if I were [calling nix-update directly](https://github.com/Mic92/nix-update/blob/cba6d5ac047ad1dfc2b703adc222b6529e986954/README.md?plain=1#L119).
However, when we use the quoted style here, the quote mark itself might be interpreted as part of the regex.
```diff
-    extraArgs = [ "--version-regex=^v([0-9.]+)$" ];
+    extraArgs = [ "--version-regex='^v([0-9.]+)$'" ];
```
```
--- SHOWING ERROR LOG FOR gemini-cli-bin-0.6.0 ----------------------

Traceback (most recent call last):
  File "/nix/store/nrnd6kc6lcl0l9x9jqpj9kf4cyj4v5kg-nix-update-1.13.1/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/nrnd6kc6lcl0l9x9jqpj9kf4cyj4v5kg-nix-update-1.13.1/lib/python3.13/site-packages/nix_update/__init__.py", line 469, in main
    package = update(options)
  File "/nix/store/nrnd6kc6lcl0l9x9jqpj9kf4cyj4v5kg-nix-update-1.13.1/lib/python3.13/site-packages/nix_update/update.py", line 209, in update
    update_hash = update_version(
        opts,
    ...<3 lines>...
        opts.version_regex,
    )
  File "/nix/store/nrnd6kc6lcl0l9x9jqpj9kf4cyj4v5kg-nix-update-1.13.1/lib/python3.13/site-packages/nix_update/update.py", line 113, in update_version
    new_version = fetch_new_version(opts, package, version, preference, version_regex)
  File "/nix/store/nrnd6kc6lcl0l9x9jqpj9kf4cyj4v5kg-nix-update-1.13.1/lib/python3.13/site-packages/nix_update/update.py", line 103, in fetch_new_version
    return fetch_latest_version(package.parsed_url, config)
  File "/nix/store/nrnd6kc6lcl0l9x9jqpj9kf4cyj4v5kg-nix-update-1.13.1/lib/python3.13/site-packages/nix_update/version/__init__.py", line 196, in fetch_latest_version
    raise VersionError(
    ...<2 lines>...
    )
nix_update.errors.VersionError: No version matched the regex. The following versions were found:
v0.8.0-nightly.20250927.19400ba8
v0.8.0-nightly.20250926.2defdcff
v0.7.0-preview.1
v0.6.1
v0.7.0-preview.0
v0.6.0
v0.6.0-preview.10
v0.6.0-preview.9
v0.6.0-preview.8
v0.6.0-preview.7


--- SHOWING ERROR LOG FOR gemini-cli-bin-0.6.0 ----------------------
The update script for gemini-cli-bin-0.6.0 failed with exit code 1
```
