From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Thu, 15 Oct 2026 23:19:28 +0000
Message-ID: <544993.rc4289247616@nixpkgs.nixlore.dev>
In-Reply-To: <544993.rc4274665575@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.rc4274665575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r4289247616
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide/default.nix b/pkgs/development/rocq-modules/rocqide/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = pname;
> +      exec = "rocqide";
> +      icon = "coq";

According to the `coq` derivation with `buildIde = true`, they do:
https://github.com/NixOS/nixpkgs/blob/e78e82ac171756c699b9745e4a6b7abe5a8dcbae/pkgs/applications/science/logic/coq/default.nix#L319

I don't know if you have more trust in Anthropic or in the original `coq` derivation authors (which probably includes you 😄)

I can't really test it myself since I use a rather weird setup without desktop icons. (could install a vm and install GNOME and nix but well...)
