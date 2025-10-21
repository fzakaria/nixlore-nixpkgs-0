From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: update all plugins
Date: Tue, 21 Oct 2025 11:57:44 +0000
Message-ID: <453928.rc2447887105@nixpkgs.nixlore.dev>
In-Reply-To: <453928.rc2447408260@nixpkgs.nixlore.dev>
References: <453928@nixpkgs.nixlore.dev> <453928.rc2447408260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453928#discussion_r2447887105
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/update-plugins.py b/pkgs/by-name/dp/dprint/plugins/update-plugins.py
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i python -p nix 'python3.withPackages (pp: [ pp.requests ])'
> +#!nix-shell -i python -p nix nixfmt-rfc-style 'python3.withPackages (pp: [ pp.requests ])'

Hmm... the replaced `nixfmt` reports warnings in my local.
Similar to https://github.com/NixOS/nixpkgs/commit/33fdeee5d4a699a14f5e16f0e958273b7f98bc67?
```
> nix-shell maintainers/scripts/update.nix --argstr package dprint-plugins.g-plane-pretty_yaml

Going to be running update for following packages:
 - g-plane-pretty_yaml-0.5.1

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - g-plane-pretty_yaml-0.5.1: UPDATING ...
 - g-plane-pretty_yaml-0.5.1: ERROR

--- SHOWING ERROR LOG FOR g-plane-pretty_yaml-0.5.1 ----------------------

evaluation warning: nixfmt was renamed to nixfmt-classic. The nixfmt attribute may be used for the new RFC 166-style formatter in the future, which is currently available as nixfmt-rfc-style
evaluation warning: nixfmt was renamed to nixfmt-classic. The nixfmt attribute may be used for the new RFC 166-style formatter in the future, which is currently available as nixfmt-rfc-style
warning: error: unable to download 'https://plugins.dprint.dev/typescript-0.95.11.wasm': Could not resolve hostname (6) Could not resolve host: plugins.dprint.dev; retrying in 342 ms
warning: error: unable to download 'https://plugins.dprint.dev/typescript-0.95.11.wasm': Could not resolve hostname (6) Could not resolve host: plugins.dprint.dev; retrying in 648 ms
warning: error: unable to download 'https://plugins.dprint.dev/typescript-0.95.11.wasm': Could not resolve hostname (6) Could not resolve host: plugins.dprint.dev; retrying in 1263 ms
warning: error: unable to download 'https://plugins.dprint.dev/typescript-0.95.11.wasm': Could not resolve hostname (6) Could not resolve host: plugins.dprint.dev; retrying in 2383 ms
error: unable to download 'https://plugins.dprint.dev/typescript-0.95.11.wasm': Could not resolve hostname (6) Could not resolve host: plugins.dprint.dev
Traceback (most recent call last):
  File "/home/kachick/repos/github.com/kachick/nixpkgs/pkgs/by-name/dp/dprint/plugins/update-plugins.py", line 154, in <module>
    update_plugins()
  File "/home/kachick/repos/github.com/kachick/nixpkgs/pkgs/by-name/dp/dprint/plugins/update-plugins.py", line 137, in update_plugins
    "hash": nix_prefetch_url(e["url"]),
            ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/kachick/repos/github.com/kachick/nixpkgs/pkgs/by-name/dp/dprint/plugins/update-plugins.py", line 34, in nix_prefetch_url
    subprocess.check_output(["nix-prefetch-url", "--type", algo, url])
  File "/nix/store/vxl8pzgkkw8vdb4agzwm58imrfclmfrx-python3-3.12.11/lib/python3.12/subprocess.py", line 466, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/vxl8pzgkkw8vdb4agzwm58imrfclmfrx-python3-3.12.11/lib/python3.12/subprocess.py", line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['nix-prefetch-url', '--type', 'sha256', 'https://plugins.dprint.dev/typescript-0.95.11.wasm']' returned non-zero exit status 1.


--- SHOWING ERROR LOG FOR g-plane-pretty_yaml-0.5.1 ----------------------
The update script for g-plane-pretty_yaml-0.5.1 failed with exit code 1
```
