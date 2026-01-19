From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Mon, 19 Jan 2026 11:23:55 +0000
Message-ID: <479368.rc2704358897@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2702067863@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2702067863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2704358897
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +
> +        update "x86_64-linux" \
> +          "$(launcherJq '.download_url.linux.amd64.sha256')" \
> +          "$(launcherJq '.download_url.linux.amd64.url')"
> +
> +        update "aarch64-darwin" \
> +          "$(launcherJq '.download_url.darwin.arm64.sha256')" \
> +          "$(launcherJq '.download_url.darwin.arm64.url')"

> We could also use substitution and use something like %nixpkgs% and then substitute it with "${../../../../..}".
Also instead of --keep NIX_PATH we could pass -I %nixpkgs% as well to make the script more reproducible.

If I understand correctly you want to write `-I NIX_PATH=nixpkgs=%nixpkgs%` in `update.sh`, and in `package.nix` do something like:
```nix
passthru.updateScript = replaceVars ./update.sh {
  nixpkgs = "some path to nixpkgs?";
};
```

I don't really see the benefit unless we can easily pass the nixpkgs path. I think it's reasonable to expect that it will be ran from the root of nixpkgs and hard code the admittedly ugly `../../../../..` which can easily break after a refactor, but I think this `by-name` structure is stable and the update script won't really be moved.

> I am not sure how to properly make code suggestions when creating a new file.

Yea, I don't think GitHub allows that, I think it's fine to just say that this code piece should go into another file and writing it in a code block. If the author is fine with that, go for it!
