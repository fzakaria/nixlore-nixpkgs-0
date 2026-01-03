From: "ljuzig" <ljuzig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.astra-monitor: cannot detect libgtop
Date: Sat, 03 Jan 2026 17:58:22 +0000
Message-ID: <474449.c3707242419@nixpkgs.nixlore.dev>
In-Reply-To: <474449@nixpkgs.nixlore.dev>
References: <474449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474449#issuecomment-3707242419
X-GitHub-Login: ljuzig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @AndreiCravtov! I’m the maintainer of **Astra Monitor**. I’m also on **NixOS** (25.11, stable).

The recommended way to solve this is specifically by adding the path to your system configuration. Have you added this to your `configuration.nix`?

```nix
environment.variables = {
    GI_TYPELIB_PATH = "/run/current-system/sw/lib/girepository-1.0";
};

```

Astra Monitor requires you to set the **GI path** in your environment variables so it can find **glibtop** ([as explained in the documentation](https://github.com/AstraExt/astra-monitor?tab=readme-ov-file#nixos-1)).

I explicitly considered creating a **custom Nix package/derivation** for the extension to handle this automatically. However, since this is a GNOME extension running inside the Shell process, attempting to alter the user environment or the Shell's environment from within a package definition is problematic and, afaik, discouraged in NixOS. Therefore, setting the variable in your global configuration remains the suggested and reliable approach, unless you have a reason to avoid that.

_Note: My testing is currently based on the 25.11 stable channel. I haven't verified this against NixOS unstable, so I cannot rule out that recent upstream changes might be affecting how these paths are resolved there._
