From: "Qusic" <Qusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm_12: init at 12.3.4
Date: Sun, 06 Sep 2026 22:38:40 +0000
Message-ID: <547612.rc3945485214@nixpkgs.nixlore.dev>
In-Reply-To: <547612.rc3938214928@nixpkgs.nixlore.dev>
References: <547612@nixpkgs.nixlore.dev> <547612.rc3938214928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547612#discussion_r3945485214
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/generic-rust.nix b/pkgs/development/tools/pnpm/generic-rust.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +  postInstall = ''
> +    makeWrapper "$out"/bin/pnpm "$out"/bin/pnpx \
> +      --add-flag "dlx"
> +
> +    ln -s "$out"/bin/pnpm "$out"/bin/pn
> +    ln -s "$out"/bin/pnpx "$out"/bin/pnx
> +  '';

seems they are installed in generic.nix by these lines:
```
install -d $out/{bin,libexec}
cp -R . $out/libexec/pnpm
```

i can validate it by creating a package.json:
```
{
  "name": "node-gyp-probe",
  "version": "1.0.0",
  "scripts": {
    "probe": "node-gyp --version"
  }
}
```

then run this and it will show node-gyp version
```
nix shell --ignore-env nixpkgs#pnpm_11 nixpkgs#nodejs-slim nixpkgs#bash --command pnpm run probe
```
