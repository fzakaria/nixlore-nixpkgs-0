From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Tue, 23 Jun 2026 01:59:56 +0000
Message-ID: <530138.rc3456541148@nixpkgs.nixlore.dev>
In-Reply-To: <530138.patch.731003ec4078@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev> <530138.patch.731003ec4078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#discussion_r3456541148
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ProtonDriveApps";
> +    repo = "sdk";
> +    tag = "cli/v${finalAttrs.version}";

It looks to me like they completely broke the repo at tag 0.4.6... there's no code. [Browsing the tag](https://github.com/ProtonDriveApps/sdk/tree/cli/v0.4.6) currently shows only markdown files

```console
❯ git rev-parse cli/v0.4.6
e16bd06162f11c5411f03f9252aed6456b268e28
```

[Permalink](https://github.com/ProtonDriveApps/sdk/tree/e16bd06162f11c5411f03f9252aed6456b268e28) in case they mutate the tag or something.

Compare with [`main`](https://github.com/ProtonDriveApps/sdk/tree/a3fc5e54984011da9f4b73ae63fd9701830842df) (again permalink), which has like... ya know... code.
