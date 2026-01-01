From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualgamepad-pc: init at 0.4.1
Date: Thu, 01 Jan 2026 14:57:48 +0000
Message-ID: <473749.rc2656411698@nixpkgs.nixlore.dev>
In-Reply-To: <473749.patch.cab00655696e@nixpkgs.nixlore.dev>
References: <473749@nixpkgs.nixlore.dev> <473749.patch.cab00655696e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473749#discussion_r2656411698
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virtualgamepad-pc/package.nix b/pkgs/by-name/vi/virtualgamepad-pc/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    install -Dm444 res/logos/SquareIcon.png $out/share/icons/hicolor/256x256/icons/VGamepadPC.png
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://kitswas.github.io/VirtualGamePad/";
> +    description = "Android phone as gamepad for PCs";
> +    license = lib.licenses.gpl3;

Sorry, one more,

```suggestion
    license = lib.licenses.gpl3Only;
```

We used to allow `gpl3` but it's ambiguous in spdx identifier. `gpl3Plus` includes "or any later versions" while `gpl3Only` don't. If the author doesn't specify this clearly, you can ask them, but I generally recommend setting it to only to solve this problem more conservatively
