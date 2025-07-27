From: "PatrickShaw" <PatrickShaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: 2.6.3 -> 3.0.0
Date: Sun, 27 Jul 2025 16:44:35 +0000
Message-ID: <428872.rc2234055510@nixpkgs.nixlore.dev>
In-Reply-To: <428872.patch.66e035f4117b@nixpkgs.nixlore.dev>
References: <428872@nixpkgs.nixlore.dev> <428872.patch.66e035f4117b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428872#discussion_r2234055510
X-GitHub-Login: PatrickShaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kea/dont-create-system-paths.patch b/pkgs/by-name/ke/kea/dont-create-system-paths.patch
> @@ -0,0 +1,15 @@
> [...]
> ++++ b/meson.build
> +@@ -1118,10 +1118,6 @@ top_docs = [
> + ]
> + install_data(top_docs, install_dir: DATADIR / 'doc/kea')
> + 
> +-install_emptydir(LOGDIR)
> +-install_emptydir(RUNSTATEDIR)
> +-install_emptydir(SHAREDSTATEDIR)

Any specific reason to use a patch as opposed to, say:

```nix
  postPatch = ''
    # Kea creates runtime folders at build time which inherently won't work with Nix so we avoid doing so
    # See: https://gitlab.isc.org/isc-projects/kea/-/blob/e933b13a8637170f32fd6666bc576fa72073f7a6/meson.build#L1121
    substituteInPlace meson.build \
      --replace-fail "install_emptydir(LOGDIR)" "# install_emptydir(LOGDIR)" \
      --replace-fail "install_emptydir(RUNSTATEDIR)" "# install_emptydir(RUNSTATEDIR)" \
      --replace-fail "install_emptydir(SHAREDSTATEDIR)" "# install_emptydir(SHAREDSTATEDIR)"
  '';
```

The benefit of the above being that it saves the need to re-patch for future bumps if meson.build has major diffs
