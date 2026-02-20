From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-linux-shell: init at 1.0.0-beta.13
Date: Fri, 20 Feb 2026 20:13:32 +0000
Message-ID: <468728.rc2834932463@nixpkgs.nixlore.dev>
In-Reply-To: <468728.rc2793392476@nixpkgs.nixlore.dev>
References: <468728@nixpkgs.nixlore.dev> <468728.rc2793392476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468728#discussion_r2834932463
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stremio-linux-shell/package.nix b/pkgs/by-name/st/stremio-linux-shell/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +
> +let
> +  # Follow upstream
> +  # https://github.com/Stremio/stremio-linux-shell/blob/v1.0.0-beta.13/flatpak/com.stremio.Stremio.Devel.json#L150
> +  cefPinned = cef-binary.override {
> +    version = "138.0.21";
> +    gitRevision = "54811fe";
> +    chromiumVersion = "138.0.7204.101";

Alright, here's an update:

It looks like we in fact _do not_ run into ABI compat issues with newer CEF versions! 🎉

I incorrectly assumed that before because Stremio would crash on startup with newer CEF versions, but it turns out that was due to leftover CEF files in `~/.local/share/stremio` when switching between different builds.

We just need one additional patch to allow local network access from the underlying Chromium as [that was disabled by default starting with Chromium 142](https://developer.chrome.com/release-notes/142#local_network_access_restrictions) and the shell requires it to connect to the server.

---

@vejeta Thanks for [your patches](https://salsa.debian.org/mendezr/stremio-gtk), they put me on the right track w.r.t. LNA.

I noticed you might be making your life harder than necessary, though, because with `06-shell-specific-url.patch`, you're switching to wrapping https://app.strem.io/shell-v4.4, which I think is intended for the old Qt-based app, rather than https://web.stremio.com, which seems intended for the new v5 apps.
