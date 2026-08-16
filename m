From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spice-gtk: 0.42 -> 0.43; split into spice-glib and spice-gtk
Date: Sun, 16 Aug 2026 14:49:56 +0000
Message-ID: <550821.rc3792017042@nixpkgs.nixlore.dev>
In-Reply-To: <550821.patch.01d482b74fd3@nixpkgs.nixlore.dev>
References: <550821@nixpkgs.nixlore.dev> <550821.patch.01d482b74fd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550821#discussion_r3792017042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spice-gtk/package.nix b/pkgs/by-name/sp/spice-gtk/package.nix
> @@ -64,44 +67,52 @@
> [...]
> -    sha256 = "sha256-k4ARfxgRrR+qGBLLZgJHm2KQ1KDYzEQtREJ/f2wOelg=";
> +  # Up until v0.42 the package was distributed via https://www.spice-space.org/download/gtk/,
> +  # however 0.43 was not published there.
> +  src = fetchFromGitLab {
> +    domain = "gitlab.freedesktop.org";
> +    owner = "spice";
> +    repo = "spice-gtk";
> +    tag = "v0.43";

```suggestion
    tag = "v${version}";
```
